# P4-CAN 4.0 · 官方 UI147 重设计 + Wi-Fi 数据通道 + 水豚噜噜仪表（iOS / Android）

这是**官方 4.0.07 App**（iOS）和**官方 4.0 安卓 App** 的可运行补丁版本：界面采用作者提供的官方 **UI 更新包 147**（见截图），不是固件 WiFi 后台页面的 iframe。原版 `P4Link` 蓝牙逻辑、设备连接、固件隧道仍然使用原作者代码。

## 下载

| 平台 | 文件 | 版本 | SHA-256 |
|---|---|---|---|
| iOS | [P4CAN-v4.0.09-ui147-wifi-unsigned.ipa](dist/P4CAN-v4.0.09-ui147-wifi-unsigned.ipa) | 4.0.09 (55) | `fe71e673acdded5d9b1e6a94fa38ed3de08d6f2ad353caa4dd3bbc6cbb1699e1` |
| Android | [P4CAN-Android-4.0.12-ui147-wifi.apk](dist/P4CAN-Android-4.0.12-ui147-wifi.apk) | 4.0.12 (52) | `566b05aa60fffa0f7bb688f936553a4b2788b5aa605e29c4de5f64a3b0993010` |

- iOS IPA **未签名**；AltStore / Sideloadly / zsign 重签。主 App 与 `P4WiFiBridge.framework` 需同一 Team。
- Android APK 用本仓库测试证书签名（`CN=P4-CAN WiFi Patch`，SHA-256 `7d86532767d196bb16933784a4b8ca51a62bf5cba6f849d3993f8f06d2e86907`）；与原作者 APK 签名不同，**需先卸载原版再安装**。
- SHA 也见同目录 `.sha256` 文件。

## 新界面（官方 UI147）

![UI147 首页](docs/ui147-home.png)

<div>
<img src="docs/ui147-control.png" width="32%" alt="控制" />
<img src="docs/ui147-status.png" width="32%" alt="车况" />
<img src="docs/ui147-wifi-sheet.png" width="32%" alt="Wi-Fi 数据通道" />
</div>

### 本轮新增

- **Wi-Fi 数据通道不再闪烁**：改为 `MutationObserver` 在 UI 每次重绘的同一轮事件循环里补回入口行；不再用 600ms 定时补行。切换设备页、状态刷新、开合弹层时入口保持在。已用 rAF 逐帧采样验证真实重绘期间 0 帧缺失。
- **仪表新增「水豚噜噜」主题**：驾驶仪表 → 右上角设置（滑杆图标）→ 样式 → **联名主题 → 水豚噜噜**。UI147 原本的 2.5D「彩虹小镇」也已是水豚噜噜赛博小镇风格；本次新增的是独立经典表盘主题，与它并存。暖粉奶油色噜噜小镇、橘子屋、橘子树、噜噜小车和橙色水豚；是原创建模的本地 SVG，不是拿高德素材截图。原有 17 个主题、字号/数据项/布局等设置不变。
- **固件高级工具**：设备页新增入口，应用内全屏打开固件 WiFi 后台（`http://<host>/`），包含新版 UI147 没有的抓包、ResearchCapture、S3XY 设备管理、R79 AP、连续 AP、国家地区、ULC、系统诊断与重置等网页后台功能。**主界面仍是 UI147**，只有这个按需打开的“高级工具页”是固件自带的网页；只在 WiFi 下可用。为它把 CSP 额外追加 `frame-src http: https:`，其他 CSP 规则未动。Android WebView 原本即 `MIXED_CONTENT_ALWAYS_ALLOW`。
- 版本：iOS 4.0.09 (55)，Android 4.0.12 (52)。

![水豚噜噜仪表主题](docs/ui147-cluster-capybara.png)

- 使用用户提供的 `p4-ui-update(13).json` 内页（**interface 147**，`logTitle`: “眨眼致谢·AP关雨刷·实验功能二级菜单”，minShell 45）。它包含原 UI 预览包没有的真实模式：检测到 `window.webkit.messageHandlers.p4` 后，用原版 App 的同一套 message bridge 读取实时状态并操作设备。
- 五个标签为 **总览 / 控制 / 车况 / 自动化 / 设备**；这是作者新版设计。主界面不使用 iframe；只有“设备 → 固件高级工具”按需全屏打开固件自己的高级工具页。
- 驾驶仪表的原有主题、数据项和功能没有改；**新增一个“水豚噜噜”主题**（不是替换原有主题），并在“设备”页加了 Wi-Fi 数据通道和固件高级工具两行。
- 原版 4.0.07 内置的 139/128 预览页被 147 页面替换；没有用 3.17.1 的旧 HTML（3.17.3 旧版见 p4can-bluetooth-wifi-hybrid 仓库的 v3.17.3 release）。

## 最新固件功能

- 对照固件 `P4can-No-Reboot-v3.29.3-rmparkbelt-rev3-32m-ota.bin`（SHA-256 `38d3847371163b585c69a54d5f02d2a79a3ee15a744e232c0a52339f83854e06`），其内嵌后台新增 `/api/apwiper/stats|update`（AP 关雨刷）与 `/api/winkty/stats|update`（眨眼致谢）。
- UI147 这两个新增功能都已包含（`logTitle` 也明确写了“眨眼致谢·AP关雨刷·实验功能二级菜单”）；此外含方向盘/座椅加热、FSD 隐藏、安全带抑制、腰托按摩、R79、Mode H、自动变道、召唤心跳、CAN GPIO、S3XY 等当前固件接口。
- 旧 App 的 48 个 `/api/` 路由中，UI147 直接包含 46 个；旧 `/api/cmd` 的快捷动作在 UI147 里改成了具体接口，旧 `/api/s3xy/turn-signal` 能力探测在新版 UI 的按键映射界面中没有对应入口。其余核心功能跟 UI147 一起保留。

## Wi-Fi 数据通道（本轮核心）

- 入口：**设备 → 系统与连接 → Wi-Fi 数据通道**（“Wi-Fi 与遥控器蓝牙”下面）。默认地址 `192.168.4.1`；可填 `host` / `host:port`，支持 `http(s)://`。
- 页面每 4 秒调用原生 `/wifi/probe`，不依赖蓝牙状态；也可以手动“重新检测”。
- 只要探测到 Wi-Fi 可用，**所有 UI147 的 `/b/api/...` 请求**（仪表快照、状态、灯光、预热、座椅、实验功能等）优先走 Device 的 HTTP API；Wi-Fi 传输错误才回退原版 BLE `P4Link`，HTTP 4xx/5xx（固件真实错误）不触发回退。
- `/api/state`、`/api/connect`、`/api/scan...`、`/api/disconnect`、`/api/cmd` 与 `/native/*` 仍走未改动的原版桥（BLE 控制 / 原生界面能力）。
- **仪表数据优先 Wi-Fi**：UI147 的 `/api/nag/stats`、`/api/snapshot?groups=home-fast`、`/api/preheat/stats` 都通过 `fg()/fgLow()` 加 `/b` 前缀进入同一路径，Wi-Fi 可达时由本补丁转发到 HTTP。
- iOS 由 `P4WiFiBridge.framework 1.2` 在 `PanelController` 的 `userContentController:didReceiveScriptMessage:replyHandler:` 里拦截；Android 由 `P4WiFiBridge`（classes2.dex）在 `MainActivity.handleBridge` 顶部拦截。Cookie、超时、错误和回退策略与 iOS 一致。
- iOS 增加 `NSAppTransportSecurity` 与 `NSLocalNetworkUsageDescription`；Android 把 `usesCleartextTraffic` 改成 `true`（局域网 HTTP 必需）。

## 打包差异

### iOS
- Base：官方 `P4-CAN-v4.0.07-unsigned.ipa`（SHA-256 `6cfbd2f0…72127`），App 二进制 `e50d48814ed204a6d5d34dd29efbad4dadfe2ede8c97a0b4bbb0024b8e0fc20d`。
- 替换 `Payload/P4Bluetooth.app/index.html`（官方 UI147（含水豚噜噜主题）+ 我们的 Wi-Fi/高级工具脚本）并加 `Frameworks/P4WiFiBridge.framework`。
- 用 LIEF 在 arm64 主二进制加一条 `@executable_path/Frameworks/P4WiFiBridge.framework/P4WiFiBridge` 的 `LC_LOAD_DYLIB`；不改 Swift `P4Link` 和界面逻辑。
- Info.plist：`4.0.09 / 55`、`P4WiFiBridgeVersion 1.2`、`P4UIPatch ui147+capybara`、ATS / 本地网络说明。
- 构建：`scripts/build_ios.sh [官方 4.0.07 IPA 路径]`。

### Android
- Base：官方 Android APK（文件名 4.0.07，包内实际 `4.0.10 (50)`，SHA-256 `59d96a55…3eca`）。
- `assets/index.html` 换成同一份 UI147 + Wi-Fi 界面；`AndroidManifest` 开启 cleartext；`MainActivity.handleBridge` 顶部插入 `P4WiFiBridge.handleBridge(...)` 调用；把帮助类编译成 `classes2.dex`。
- 补上 UI147 使用的 `/native/open-douyin`、`/native/open-wechat` 两个安卓缺口（调用外部 App/URL）；其余 UI147 `/native/*` 能力在官方 4.0.10 已存在。
- 版本 `4.0.12 (52)`；APK v2+v3 签名测试。构建 / 反编译项目在 `android/`。

## 验证与边界

见 [docs/VERIFICATION.md](docs/VERIFICATION.md)。本轮额外做了：WiFi 入口逐帧稳定测试（同一设备页重绘时 0 帧缺失）、水豚噜噜选择/应用测试、固件高级工具 iframe（模拟固件后台）打开/关闭测试。已做的：iOS 真实对象测试（含 `/b/api` WiFi 拦截和 BLE 回退）、UI147 离线结构 smoke、真实模式 + 模拟原生桥 smoke、Android 打包/签名/aapt 检查。

**没有**真 iPhone、真实 WKWebView、真 BLE+WiFi 设备或 Android 模拟器/真机验证；所有值来自官方 UI 的离线状态或 mock。原版 UI 的官方页面包若之后被“APP 更新与页面包”手动导入/应用，可能覆盖本补丁加的 Wi-Fi 行、水豚噜噜主题和高级工具入口（原生 Wi-Fi 路由仍在，但会失去 UI 入口）；不要导入原官方 UI 包。

## 来源与声明

- 原作者：baicyber / P4can-No-Reboot（固件、iOS App、Android App、官方 UI 更新包）。
- 本仓库只包含对官方包的 UI/WiFi 加载补丁及必要的构建脚本；`P4WiFiBridge` 为本地新增。
- 详细来源 hash、包内容验证见 [docs/PROVENANCE.md](docs/PROVENANCE.md)。
