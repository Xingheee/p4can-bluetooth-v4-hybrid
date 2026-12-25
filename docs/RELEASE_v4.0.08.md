# P4-CAN 4.0.08 (iOS) / 4.0.11 (Android) · UI147 + Wi-Fi

- iOS 文件：`P4CAN-v4.0.08-ui147-wifi-unsigned.ipa`；版本 4.0.08 (54)；SHA-256 `a9a78e2dc59c19fc162d80b32f0ebb7ffafd4e29addd4940ae578a8df681be81`
- Android 文件：`P4CAN-Android-4.0.11-ui147-wifi.apk`；版本 4.0.11 (51)；SHA-256 `e812f2f40d34ac624b9bb6d88b77c10b99c8397e814fc6aabbfc2d637f4a5bd3`
- 基线：官方 iOS 4.0.07 二进制/壳 + 官方 UI 更新包 147；官方 Android 4.0.10/50 + 同一 UI147。

## 这版

- **界面换代**：官方 UI147 的 5 页（总览 / 控制 / 车况 / 自动化 / 设备），告别旧版 3.17.1 布局和固件网页 iframe。
- **Wi-Fi 数据通道**：设备页新增入口。Wi-Fi 可达时所有 `/b/api/*`（含仪表快照）优先 HTTP；传输失败回退 BLE，HTTP 错误不回落；`/api/state`、连接等继续 BLE。
- **最新固件**：对照 `v3.29.3-rmparkbelt-rev3-32m-ota.bin`；UI147 已支持新增 `/api/apwiper/*`（AP 关雨刷）与 `/api/winkty/*`（眨眼致谢）。
- **仪表（cluster）零改动**：UI147 的驾驶仪表 UI/功能不作自定义修改。
- **Android 同步**：同一 UI147 + Wi-Fi helper；开启局域网明文 HTTP；补 `/native/open-douyin`、`/native/open-wechat`。测试签名，需卸载原版。
- 原版 BLE `P4Link` / 设备连接逻辑保留；仅加 UI 加载、WiFi 转发和版本/权限配置。

## 已知边界

- 无真机/模拟器实测；本机验证见 `docs/VERIFICATION.md`。
- iOS UI147 若被“APP 更新与页面包”手动替换，可能失去本补丁的 Wi-Fi 设置入口（原生 Wi-Fi 转发仍装但会因没探测而不启用）；不要导入原官方 UI 包。
- 固件网页后台里 UI147 没有对应界面的 lab 工具（capture / researchcapture / S3XY 设备管理）没有重做 UI。
- 重签 iOS、Android 请见 README。
