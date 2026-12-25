# P4-CAN 4.0 · 官方 UI147 重设计 + Wi-Fi 数据通道（iOS / Android）

这是**官方 4.0.07 App**（iOS）和**官方 4.0 安卓 App** 的可运行补丁版本：界面采用作者提供的官方 **UI 更新包 147**（见截图），不是固件 WiFi 后台页面的 iframe。原版 `P4Link` 蓝牙逻辑、设备连接、固件隧道仍然使用原作者代码。

## 下载

| 平台 | 文件 | 版本 | SHA-256 |
|---|---|---|---|
| iOS | [P4CAN-v4.0.08-ui147-wifi-unsigned.ipa](dist/P4CAN-v4.0.08-ui147-wifi-unsigned.ipa) | 4.0.08 (54) | `a9a78e2dc59c19fc162d80b32f0ebb7ffafd4e29addd4940ae578a8df681be81` |
| Android | [P4CAN-Android-4.0.11-ui147-wifi.apk](dist/P4CAN-Android-4.0.11-ui147-wifi.apk) | 4.0.11 (51) | `e812f2f40d34ac624b9bb6d88b77c10b99c8397e814fc6aabbfc2d637f4a5bd3` |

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

- 使用用户提供的 `p4-ui-update(13).json` 内页（**interface 147**，`logTitle`: “眨眼致谢·AP关雨刷·实验功能二级菜单”，minShell 45）。它包含原 UI 预览包没有的真实模式：检测到 `window.webkit.messageHandlers.p4` 后，用原版 App 的同一套 message bridge 读取实时状态并操作设备。
- 五个标签为 **总览 / 控制 / 车况 / 自动化 / 设备**；这是作者新版设计。**没有**把固件 Wi-Fi 后台网页塞回 App，也没有 iframe。
- **驾驶仪表 / cluster 的 UI、样式和功能没有改**（沿用 UI147 原文；本补丁只加了“设备”页的 Wi-Fi 数据通道行与底部弹层）。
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
- 替换 `Payload/P4Bluetooth.app/index.html`（官方 UI147 + 我们的 Wi-Fi 行/弹层脚本）并加 `Frameworks/P4WiFiBridge.framework`。
- 用 LIEF 在 arm64 主二进制加一条 `@executable_path/Frameworks/P4WiFiBridge.framework/P4WiFiBridge` 的 `LC_LOAD_DYLIB`；不改 Swift `P4Link` 和界面逻辑。
- Info.plist：`4.0.08 / 54`、`P4WiFiBridgeVersion 1.2`、`P4UIPatch ui147`、ATS / 本地网络说明。
- 构建：`scripts/build_ios.sh [官方 4.0.07 IPA 路径]`。

### Android
- Base：官方 Android APK（文件名 4.0.07，包内实际 `4.0.10 (50)`，SHA-256 `59d96a55…3eca`）。
- `assets/index.html` 换成同一份 UI147 + Wi-Fi 界面；`AndroidManifest` 开启 cleartext；`MainActivity.handleBridge` 顶部插入 `P4WiFiBridge.handleBridge(...)` 调用；把帮助类编译成 `classes2.dex`。
- 补上 UI147 使用的 `/native/open-douyin`、`/native/open-wechat` 两个安卓缺口（调用外部 App/URL）；其余 UI147 `/native/*` 能力在官方 4.0.10 已存在。
- 版本 `4.0.11 (51)`；AES/APK v2+v3 签名测试。构建 / 反编译项目在 `android/`。

## 验证与边界

见 [docs/VERIFICATION.md](docs/VERIFICATION.md)。已做的：iOS 真实对象测试（含 `/b/api` WiFi 拦截和 BLE 回退）、UI147 离线结构 smoke、真实模式 + 模拟原生桥 smoke、Android 打包/签名/aapt 检查。

**没有**真 iPhone、真实 WKWebView、真 BLE+WiFi 设备或 Android 模拟器/真机验证；所有值来自官方 UI 的离线状态或 mock。原版 UI 的官方页面包若之后被“APP 更新与页面包”手动导入/应用，可能覆盖本补丁加的 Wi-Fi 行（原生 WiFi 路由仍在，但会失去主机设置入口）。本版本不包含固件后台网页里那些 UI147 没有页面的 lab 工具（如 capture / researchcapture / S3XY 设备管理详情）。

## 来源与声明

- 原作者：baicyber / P4can-No-Reboot（固件、iOS App、Android App、官方 UI 更新包）。
- 本仓库只包含对官方包的 UI/WiFi 加载补丁及必要的构建脚本；`P4WiFiBridge` 为本地新增。
- 详细来源 hash、包内容验证见 [docs/PROVENANCE.md](docs/PROVENANCE.md)。
