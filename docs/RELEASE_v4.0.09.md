# P4-CAN 4.0.09 (iOS) / 4.0.12 (Android) · 水豚噜噜 + 高级固件工具

- iOS：`P4CAN-v4.0.09-ui147-wifi-unsigned.ipa`，4.0.09 (55)，SHA-256 `fe71e673acdded5d9b1e6a94fa38ed3de08d6f2ad353caa4dd3bbc6cbb1699e1`
- Android：`P4CAN-Android-4.0.12-ui147-wifi.apk`，4.0.12 (52)，SHA-256 `566b05aa60fffa0f7bb688f936553a4b2788b5aa605e29c4de5f64a3b0993010`
- 基线仍为官方 iOS 4.0.07 壳 + 官方 UI147 + 官方 Android 4.0.10/50；原版 P4Link / BLE 未改。

## 本轮改动

1. **修复 iOS Wi-Fi 数据通道入口闪烁**：原 600ms `setInterval` 在 UI 每次 `render()` 重绘后留下短暂空档；改为 `MutationObserver` 在同一个微任务/绘制帧前补回行，并在插入后立即重算状态文案。实测同一设备页触发重绘时连续 rAF 采样 0 帧缺失。
2. **新增“水豚噜噜”仪表主题**：驾驶仪表 → 右上角设置 → 样式 → “联名主题 / 水豚噜噜”（skin index 17）。暖粉奶油色噜噜小镇、橘子屋、橘子树、水豚小车，使用本地 SVG 原始制作（未使用高德素材）；原有 17 个主题和仪表数据项/字号/布局设置全部保留。UI147 的模板代码改动仅是注册 skin 17、picker 分组和切换逻辑；未改其他皮肤。
3. **补回网页后台功能**：设备页新增“固件高级工具”，App 内全屏加载 `http://<host>/` 固件 WiFi 后台（不是主界面）。覆盖 UI147 没有的 capture、researchcapture、drivermonitor、S3XY 设备管理、R79 AP、连续 AP、country、ULC、系统诊断/重置等。主界面仍是官方 UI147。
   - CSP 追加 `frame-src http: https:`（其余原规则不动）。
   - 只有 WiFi 可用时才有内容；iOS ATS 已允许局域网 HTTP；Android 原本 mixedContentMode=1。
4. 版本号上升：iOS 4.0.09/55；Android 4.0.12/52。

## 未验证

无真机 iPhone/Android、真实 WKWebView、真实 BLE+WiFi 测试。详见 `VERIFICATION.md`。
