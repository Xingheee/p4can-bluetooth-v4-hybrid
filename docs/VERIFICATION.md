# 验证记录 — P4-CAN 4.0（UI147 + Wi-Fi 数据通道）

日期：2026-12-25。macOS arm64，Xcode 27.3，Python 3.11，Playwright 1.54（Chrome headless），LIEF，Apktool 3.0.3，Android build-tools 34.0.0。
“生产构建”中的 UI 数据来自离线 UI147 状态或 mock，**没有真机结论**。

## iOS（4.0.08 / 54）

| 检查 | 结果 |
|---|---|
| 官方底包 | `P4-CAN-v4.0.07-unsigned.ipa` SHA-256 `6cfbd2f0…72127`；`P4Bluetooth` arm64 二进制 SHA-256 `e50d4881…c20d`；原 `index.html`（interface 139）SHA-256 `5c2c1733…21cc` |
| 替换 UI | 官方 `p4-ui-update(13).json` 解出的 interface 147 HTML：独立文件 SHA-256 `f17dcd6d…ffd`；加 Wi-Fi UI 后 `web/index.html` SHA-256 `9eed171d…4bd`；运行时页面 1,880,012 bytes |
| 打包 | final IPA SHA-256 `a9a78e2d…e81`；Info.plist `4.0.08 (54)`、`P4WiFiBridgeVersion 1.2`、`P4UIPatch ui147`、ATS 与本地网络说明存在；`unzip -tq` 通过 |
| 注入 | LIEF 添加 `@executable_path/Frameworks/P4WiFiBridge.framework/P4WiFiBridge`；`otool -L` / `dyld_info -dependents` 可见；原二进制 `LC_DYLD_CHAINED_FIXUPS` 仍在；framework Info 1.2 (3)，arm64 |
| 对象测试 `tests/run_objc_tests.sh` | `P4WiFiTransportSmoke: all assertions passed`；`P4WiFiInjectorSmoke: all assertions passed`（含：WiFi 可达时 `/b/api/profile/status` 走 HTTP；不可达时走原 IMP；`/wifi/status` 仍被 injector 拦） |
| UI 离线 smoke `tests/offline_ui_smoke.py` | **UI147_OFFLINE_SMOKE_OK**：5 个新 tab；没有 iframe；设备页出现 `Wi-Fi 数据通道` 行；弹层打开、含 host 输入；Escape 关闭；page error 0 |
| UI 真实模式 smoke `tests/real_ui_smoke.py` | 用 mock `window.webkit.messageHandlers.p4` 模拟 `/api/state` 与所有 `/b/api/*`：UI147 的 `REAL` 模式接管后显示实时状态；设备页 WiFi 行与弹层显示 `Wi-Fi 已连接 · 数据与仪表优先走 Wi-Fi`；page error 0 |
| 前端语法 | Node `new Function` 通过 `p4wifi-ui.js`；HTML 仅追加 built-in UI147 + 一行 `p4wifi-style/script` |

## Android（4.0.11 / 51）

| 检查 | 结果 |
|---|---|
| 官方底包 | `P4-CAN-Android-v4.0.07.apk` SHA-256 `59d96a55…3eca`；包内实际 versionName `4.0.10` / versionCode 50 / targetSdk 34 / minSdk 26 |
| 替换 UI | `assets/index.html` 与 iOS 同一份 UI147 + Wi-Fi UI（SHA-256 `9eed171d…4bd`） |
| Java 补丁 | 新 `P4WiFiBridge` 编译成 `classes2.dex`（SHA-256 `bc60a082…7ecb`）；`MainActivity.handleBridge` 在解析 path/method/body 后调用 `P4WiFiBridge.handleBridge(...)`；修补由 apktool 成功编译出 classes.dex |
| Manifest | `versionName 4.0.11`、`versionCode 51`、`usesCleartextTraffic=true`；`INTERNET` 权限仍在 |
| 签名/打包 | APK SHA-256 `e812f2f4…5bd3`；apksigner verify 通过（v2+v3；signer SHA-256 `7d865327…6907`）；`aapt2 dump badging` 显示 4.0.11/51；`unzip -l` 有 classes2.dex 与 1.88 MB `assets/index.html` |
| 新增原生缺口 | `/native/open-douyin`、`/native/open-wechat` 走新 Java `openExternal`（Intent ACTION_VIEW）|

## 没有验证 / 边界

- 无真机 iPhone、真实 WKWebView、真实蓝牙/ Wi-Fi 外设、Android 模拟器或真机；无法验证真机 dyld 加载、签名、下载安装、Cookie/401、真实 BLE/HTTP 行为。
- iOS 4.0.07 二进制包含 `LC_DYLD_CHAINED_FIXUPS`，LIEF 提示该 command 未解析但写入后 `otool`/`dyld_info` 仍识别 new dylib；没有设备启动验证。
- 真实模式 smoke 的桥是 Playwright 注入的 mock；Android WiFi 逻辑只完成编译/打包，没有运行时测试（iOS 的等价逻辑有 macOS ObjC 测试）。
- Wi-Fi 可达时拦截 `/b/api`，HTTP 错误不回退，传输异常才回 BLE；超时可能重试 POST。
- UI147 是新官方 UI；它没提供页面入口的固件后台 lab 接口（capture / researchcapture / S3XY device management 等）没有重新实现 UI。旧 `/api/s3xy/turn-signal` 探测也未被 UI147 使用。
