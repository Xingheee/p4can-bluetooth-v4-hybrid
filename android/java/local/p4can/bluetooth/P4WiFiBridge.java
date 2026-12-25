package local.p4can.bluetooth;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;

import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Field;
import java.net.CookieHandler;
import java.net.CookieManager;
import java.net.CookiePolicy;
import java.net.HttpURLConnection;
import java.net.URI;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * Android counterpart of the iOS P4WiFiBridge.
 *
 * The UI update 147 sends every firmware API call as `/b/api/...` through the
 * same WebView bridge as before. When a Wi-Fi probe succeeded, those calls are
 * served over the local HTTP API instead of the BLE tunnel. Transport failures
 * fall back to the untouched P4Link; real HTTP errors do not.
 */
final class P4WiFiBridge {
    private static final String PREFS = "p4wifi";
    private static final String KEY_HOST = "host";
    private static final String DEFAULT_HOST = "192.168.4.1";
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService EXEC = Executors.newCachedThreadPool();

    private static volatile String host;
    private static volatile boolean reachable = false;
    private static volatile boolean checking = false;
    private static volatile String lastError = "";

    private P4WiFiBridge() {}

    private static synchronized void init(Context context) {
        if (host != null) return;
        SharedPreferences sp = context.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        String h = sp.getString(KEY_HOST, DEFAULT_HOST);
        host = (h == null || h.length() == 0) ? DEFAULT_HOST : h;
        try {
            if (!(CookieHandler.getDefault() instanceof CookieManager)) {
                CookieHandler.setDefault(new CookieManager(null, CookiePolicy.ACCEPT_ALL));
            }
        } catch (Throwable ignored) {
        }
    }

    /** Called at the very top of MainActivity.handleBridge after parsing path/method/body. */
    static boolean handleBridge(MainActivity activity, MainActivity.BridgeReply reply,
                                String path, String method, String body) {
        if (activity == null || reply == null || path == null || method == null) return false;
        init(activity);
        if (path.startsWith("/wifi/")) {
            handleWifi(activity, reply, path, method, body == null ? "" : body);
            return true;
        }
        if (path.equals("/native/open-douyin") || path.equals("/native/open-wechat")) {
            openExternal(activity, reply, path, body == null ? "" : body);
            return true;
        }
        if (path.startsWith("/b/api/") && reachable) {
            startFetch(activity, reply, path, method, body == null ? "" : body);
            return true;
        }
        return false;
    }

    private static void handleWifi(MainActivity activity, MainActivity.BridgeReply reply,
                                   String path, String method, String body) {
        if (path.equals("/wifi/status")) {
            reply.resolve(statusEnvelope());
            return;
        }
        if (path.equals("/wifi/probe")) {
            probe(reply);
            return;
        }
        if (path.equals("/wifi/set-host")) {
            String next = null;
            try {
                JSONObject obj = new JSONObject(body);
                next = normalizeHost(obj.optString("host", ""));
            } catch (Throwable ignored) {
            }
            if (next == null) {
                reply.resolve(errorEnvelope("Wi-Fi 地址无效"));
                return;
            }
            host = next;
            reachable = false;
            lastError = "";
            synchronized (P4WiFiBridge.class) {
                try {
                    activity.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                            .edit().putString(KEY_HOST, next).apply();
                } catch (Throwable ignored) {
                }
            }
            reply.resolve(statusEnvelope());
            return;
        }
        reply.resolve(errorEnvelope("不支持该 WiFi 请求"));
    }

    private static String normalizeHost(String raw) {
        try {
            String s = raw == null ? "" : raw.trim();
            if (s.length() == 0) return null;
            if (!s.contains("://")) s = "http://" + s;
            URI u = new URI(s);
            String scheme = u.getScheme();
            if (!"http".equalsIgnoreCase(scheme) && !"https".equalsIgnoreCase(scheme)) return null;
            String h = u.getHost();
            if (h == null || h.length() == 0) return null;
            if (u.getUserInfo() != null) return null;
            if (u.getPath() != null && u.getPath().length() > 1) return null;
            if (u.getQuery() != null || u.getFragment() != null) return null;
            int port = u.getPort();
            return port > 0 ? (h + ":" + port) : h;
        } catch (Throwable t) {
            return null;
        }
    }

    private static void probe(final MainActivity.BridgeReply reply) {
        checking = true;
        EXEC.execute(new Runnable() {
            @Override public void run() {
                try {
                    HttpResponse r = request("/api/profile/status", "GET", "");
                    if (r.code >= 200 && r.code < 500) {
                        reachable = true;
                        lastError = "";
                    } else {
                        reachable = false;
                        lastError = "HTTP " + r.code;
                    }
                } catch (Throwable t) {
                    reachable = false;
                    lastError = "连接失败";
                } finally {
                    checking = false;
                }
                final JSONObject out = statusEnvelope();
                MAIN.post(new Runnable() {
                    @Override public void run() { reply.resolve(out); }
                });
            }
        });
    }

    private static void startFetch(final MainActivity activity, final MainActivity.BridgeReply reply,
                                   final String originalPath, final String method, final String body) {
        final String apiPath = originalPath.substring(2); // strip leading "/b"
        EXEC.execute(new Runnable() {
            @Override public void run() {
                try {
                    final HttpResponse r = request(apiPath, method, body);
                    if (r.code >= 200 && r.code < 300) {
                        final JSONObject data = parseSuccess(r, apiPath);
                        MAIN.post(new Runnable() {
                            @Override public void run() { reply.resolve(data); }
                        });
                    } else {
                        // A real HTTP response means the host is reachable. Do not
                        // retry a state-changing request through BLE.
                        reachable = true;
                        final JSONObject error = parseError(r);
                        MAIN.post(new Runnable() {
                            @Override public void run() { reply.resolve(error); }
                        });
                    }
                } catch (Throwable t) {
                    reachable = false;
                    lastError = "连接失败";
                    MAIN.post(new Runnable() {
                        @Override public void run() {
                            routeOverBle(activity, reply, originalPath, method, body);
                        }
                    });
                }
            }
        });
    }

    private static JSONObject parseSuccess(HttpResponse r, String apiPath) {
        String text = r.text == null ? "" : r.text.trim();
        if (text.length() == 0) {
            JSONObject empty = new JSONObject();
            try { empty.put("ok", true); } catch (Throwable ignored) {}
            return empty;
        }
        try {
            return new JSONObject(text);
        } catch (Throwable ignored) {
        }
        if (apiPath.contains(".csv")) {
            try {
                JSONObject o = new JSONObject();
                o.put("csv", r.text);
                return o;
            } catch (Throwable ignored) {
            }
        }
        return errorEnvelope("Wi-Fi 响应不是 JSON");
    }

    private static JSONObject parseError(HttpResponse r) {
        String text = r.text == null ? "" : r.text.trim();
        try {
            JSONObject obj = new JSONObject(text);
            if (!obj.has("ok")) obj.put("ok", false);
            if (obj.optBoolean("ok", false) == true) obj.put("ok", false);
            if (!obj.has("error")) obj.put("error", "HTTP " + r.code);
            return obj;
        } catch (Throwable ignored) {
        }
        return errorEnvelope("HTTP " + r.code);
    }

    private static void routeOverBle(MainActivity activity, MainActivity.BridgeReply reply,
                                     String path, String method, String body) {
        try {
            Field field = MainActivity.class.getDeclaredField("link");
            field.setAccessible(true);
            final P4Link link = (P4Link) field.get(activity);
            if (link == null) {
                reply.resolve(errorEnvelope("蓝牙尚未初始化"));
                return;
            }
            link.route(path, method, body, new P4Link.Reply() {
                @Override public void reply(JSONObject json) { reply.resolve(json); }
            });
        } catch (Throwable t) {
            reply.resolve(errorEnvelope("蓝牙回退失败"));
        }
    }

    private static void openExternal(MainActivity activity, MainActivity.BridgeReply reply,
                                     String path, String body) {
        try {
            String url = body == null ? "" : body.trim();
            if (path.equals("/native/open-wechat")) {
                if (url.length() == 0) url = "weixin://";
            } else if (url.length() == 0) {
                url = "https://v.douyin.com/R22y-VJAyhw";
            }
            Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse(url));
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            activity.startActivity(intent);
            reply.resolve(okEnvelope());
        } catch (Throwable t) {
            reply.resolve(errorEnvelope("无法打开外部应用"));
        }
    }

    private static JSONObject statusEnvelope() {
        try {
            JSONObject w = new JSONObject();
            w.put("host", host == null ? DEFAULT_HOST : host);
            w.put("reachable", reachable);
            w.put("checking", checking);
            w.put("error", lastError == null ? "" : lastError);
            JSONObject out = new JSONObject();
            out.put("ok", true);
            out.put("wifi", w);
            return out;
        } catch (Throwable t) {
            return okEnvelope();
        }
    }

    private static JSONObject okEnvelope() {
        try { JSONObject o = new JSONObject(); o.put("ok", true); return o; }
        catch (Throwable t) { return new JSONObject(); }
    }

    private static JSONObject errorEnvelope(String message) {
        try {
            JSONObject o = new JSONObject();
            o.put("ok", false);
            o.put("error", message == null ? "请求失败" : message);
            return o;
        } catch (Throwable t) {
            return new JSONObject();
        }
    }

    private static final class HttpResponse {
        final int code;
        final String text;
        HttpResponse(int code, String text) { this.code = code; this.text = text; }
    }

    private static HttpResponse request(String path, String method, String body) throws Exception {
        String h = host == null ? DEFAULT_HOST : host;
        boolean secure = h.toLowerCase().startsWith("https://");
        URL url = new URL((secure ? "" : "http://") + h + path);
        HttpURLConnection c = (HttpURLConnection) url.openConnection();
        c.setConnectTimeout(2600);
        c.setReadTimeout(3600);
        c.setInstanceFollowRedirects(true);
        c.setRequestMethod(method == null || method.length() == 0 ? "GET" : method);
        c.setRequestProperty("Accept", "application/json, text/plain, */*");
        c.setRequestProperty("User-Agent", "P4-CAN-Android/4.0.11");
        if (body != null && body.length() > 0 && !"GET".equalsIgnoreCase(method)) {
            c.setDoOutput(true);
            c.setRequestProperty("Content-Type", "application/json; charset=utf-8");
            byte[] bytes = body.getBytes(StandardCharsets.UTF_8);
            OutputStream os = c.getOutputStream();
            try { os.write(bytes); } finally { os.close(); }
        }
        int code = c.getResponseCode();
        InputStream in = code >= 400 ? c.getErrorStream() : c.getInputStream();
        String text = in == null ? "" : readAll(in);
        c.disconnect();
        return new HttpResponse(code, text);
    }

    private static String readAll(InputStream in) throws Exception {
        try {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
            return out.toString("UTF-8");
        } finally {
            in.close();
        }
    }
}
