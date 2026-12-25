package local.p4can.bluetooth;
public class MainActivity extends android.app.Activity {
    public interface BridgeReply {
        void resolve(org.json.JSONObject o);
        void reject(String message);
    }
}
