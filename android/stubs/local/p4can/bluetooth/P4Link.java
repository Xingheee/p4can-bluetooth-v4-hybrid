package local.p4can.bluetooth;
final class P4Link {
    interface Reply { void reply(org.json.JSONObject o); }
    void route(String path, String method, String body, Reply reply) {}
}
