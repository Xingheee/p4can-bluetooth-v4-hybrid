# Android patch build

`decoded/` is Apktool 3.0.3 output from the official 4.0.07 APK (internally 4.0.10 / 50).
Changes vs that output:

- `decoded/assets/index.html` ← `../web/index.html`（官方 UI147 + Wi-Fi UI）
- `decoded/smali/local/p4can/bluetooth/MainActivity.smali` calls
  `P4WiFiBridge.handleBridge(MainActivity, BridgeReply, path, method, body)`
  after parsing path/method/body. A `:cond_p4wifi_fall` label continues the original code.
- `decoded/AndroidManifest.xml`: `usesCleartextTraffic=true` (for the P4-CAN LAN HTTP API).
- `decoded/apktool.yml`: version 4.0.12 / 52.
- `java/local/p4can/bluetooth/P4WiFiBridge.java`: new Java helper compiled with javac and d8
  into `classes2.dex` (staged as extra dex entry).
- `signing/p4can-wifi-test.jks`: public test key, storepass/keypass `p4canwifi`, alias `p4can`.

Rebuild (SDK 34 cmdline tools):

```bash
apktool b -f -o build/unsigned-stage.apk decoded
# compile P4WiFiBridge.java against the SDK + stubs, then d8 to build/dex/classes.dex;
# zip it as classes2.dex into unsigned-stage.apk
zipalign -f -p 4 build/unsigned-stage.apk build/aligned.apk
apksigner sign --ks signing/p4can-wifi-test.jks --ks-pass pass:p4canwifi \
  --key-pass pass:p4canwifi --out ../dist/P4CAN-Android-4.0.12-ui147-wifi.apk build/aligned.apk
```

`build/` is ignored; the final signed APK is in `../dist/`.
