# 验证记录 — P4-CAN 4.0.09 iOS / 4.0.12 Android

日期：2026-12-25。macOS arm64，Xcode 27.3，Python 3.11，Playwright 1.54（Chrome headless），LIEF，Apktool 3.0.3，Android build-tools 34.0.0。
“生产构建”中的 UI 数据来自离线 UI147 状态或 mock，**没有真机结论**。

## iOS（4.0.09 / 55）

| 检查 | 结果 |
|---|---|
| 官方底包 | `P4-CAN-v4.0.07-unsigned.ipa` SHA-256 `6cfbd2f0…72127`；`P4Bluetooth` arm64 二进制 `e50d4881…c20d`；原 `index.html`（interface 139）`5c2c1733…21cc` |
| UI147 | 官方 `p4-ui-update(13).json` 解包 HTML，加水豚噜噜主题后 `web/ui147.html` SHA-256 `f5ba7dd0…a65b`；加入 WiFi/高级工具 UI 和 CSP 后 `web/index.html` SHA-256 `af50cb84…9fa5`（1,900,232 bytes）；`p4wifi-ui.js` `d2b08746…c9ba`；`p4capy.css` `041b78f4…49d8` |
| 打包 | final IPA SHA-256 `fe71e673…99e1`；Info.plist `4.0.09 / 55`、`P4WiFiBridgeVersion 1.2`、`P4UIPatch ui147+capybara`、ATS 与本地网络说明存在；`unzip -tq` 通过 |
| 注入 | LIEF 添加 `@executable_path/Frameworks/P4WiFiBridge.framework/P4WiFiBridge`；`otool -L` / `dyld_info -dependents` 可见；原二进制 `LC_DYLD_CHAINED_FIXUPS` 仍在；framework 1.2 (3)，arm64 |
| 对象测试 `tests/run_objc_tests.sh` | `P4WiFiTransportSmoke: all assertions passed`；`P4WiFiInjectorSmoke: all assertions passed`（WiFi 可达时 `/b/api/profile/status` 走 HTTP；不可达时回原 IMP；`/wifi/status` 由 injector 处理） |
| UI 离线 smoke `tests/offline_ui_smoke.py` | `UI147_OFFLINE_SMOKE_OK`：5 个新 tab；主页面没有 iframe；设备页有 WiFi 行；WiFi 弹层打开/关闭；page error 0 |
| 本轮 smoke `tests/v409_theme_tools_smoke.py` | `V409_THEME_TOOLS_SMOKE_OK`：样式选择器出现“联名主题 / 水豚噜噜”，点击后 `data-skin=17`；同页重绘时 rAF 逐帧采样 `__miss=0`（`__frames>10`）；点击高级工具后 overlay / iframe 出现并加载测试页、可关闭 |
| UI 真实模式 smoke `tests/real_ui_smoke.py` | 用 mock `window.webkit.messageHandlers.p4` 模拟 `/api/state` 与 `/b/api/*`：UI147 的 REAL 模式接管；WiFi 行读到 `127.0.0.1:8080 · 可用，优先使用`，弹层显示已连接 WiFi 优先；page error 0 |
| 水豚噜噜视觉检查 | `docs/ui147-cluster-capybara.png`：暖粉天空、噜噜小镇、橘子屋/树、水豚小车；`skin` picker 保持 9 个原动态 + 9 个原经典 + 新 1 个“联名主题” |
| 前端语法 | Node `new Function` 通过 `p4wifi-ui.js`；对 UI147 内嵌压缩 JS 修改后仍通过在浏览器里加载执行（page error 0） |

## Android（4.0.12 / 52）

| 检查 | 结果 |
|---|---|
| 官方底包 | `P4-CAN-Android-v4.0.07.apk` SHA-256 `59d96a55…3eca`；包内实际 `4.0.10 / 50`，targetSdk 34 / minSdk 26 |
| 替换 UI | `assets/index.html` 与 iOS 同一份（SHA-256 `af50cb84…9fa5`） |
| Java 补丁 | `P4WiFiBridge` 编译成 `classes2.dex`（helper 未变，SHA-256 `bc60a082…7ecb`）；`MainActivity.handleBridge` 调用 `P4WiFiBridge.handleBridge(...)` |
| Manifest | `versionName 4.0.12`、`versionCode 52`、`usesCleartextTraffic=true`；`INTERNET` 权限存在 |
| 签名/打包 | APK SHA-256 `566b05aa…3010`；apksigner verify 通过（v2+v3；signer SHA-256 `7d865327…6907`）；`aapt2 dump badging` 4.0.12/52；`unzip -l` 有 classes2.dex 与 1.90 MB 的 `assets/index.html` |
| 安卓原有缺口 | `/native/open-douyin`、`/native/open-wechat` 走新的 Java `openExternal`（Intent ACTION_VIEW） |

## 没有验证 / 边界

- 无真机 iPhone、真实 WKWebView、真实蓝牙/Wi-Fi 外设、Android 模拟器或真机；无法验证真机 dyld 加载、签名、安装、Cookie/401、真实 BLE/HTTP 行为。
- iOS 4.0.07 二进制有 `LC_DYLD_CHAINED_FIXUPS`，LIEF 提示该 command 未解析但写入后 `otool`/`dyld_info` 仍识别 new dylib；无设备启动验证。
- 真实模式 smoke 的桥是 Playwright 注入的 mock；Android 的等价 WiFi 逻辑只编译打包，没有运行时测试（iOS 逻辑有 macOS ObjC 测试）。
- Wi-Fi 可达时拦截 `/b/api`；HTTP 错误不回退，传输异常才回 BLE；超时可能重试 POST。
- **高级工具页是固件自带的网页后台**（按需全屏 iframe），不是重做成原生 UI；它只在有 WiFi 时可用。主界面仍是 UI147。Chromium 的 deviceScaleFactor>1 下 iframe 的 meta-viewport 会缩半（之前验证过 iOS Safari 模拟器的 innerWidth 与外层一致 402）；截图/验收以真机为准。
- 水豚噜噜为本地原创 SVG 灵感设计，并非高德官方素材；仅供此非官方个人修改。
- 官方 UI 页面包若之后被“APP 更新与页面包”手动导入/应用，可能覆盖本补丁的 WiFi 入口、主题和高级工具入口。
