# 来源与哈希

## 官方材料（用户提供）

| 文件 | 说明 | SHA-256 |
|---|---|---|
| `P4-CAN-v4.0.07-unsigned.ipa` | iOS 官方 4.0.07，app binary 功能完整、内置 UI 是 interface 139 预览 | `6cfbd2f09670a412dcf28f4ba62c43b8ee0a63c893a5fb170e69c23421d72127` |
| `P4-CAN-Android-v4.0.07.apk` | Android 官方包（内部 4.0.10/50），内置 interface 139 预览 → **提供源码 P4Link** | `59d96a55d132e5228383eedf6c1644d50aa063990f5e690f519961b5d13c3eca` |
| `p4-ui-update(13).json` | 官方 UI 更新包，payload version 147，minShell 45，logTitle 眨眼致谢·AP关雨刷·实验功能二级菜单；HTML 1,869,352 bytes | `638e8bf1eb379efcbf568be9e0b8bf1545b942178a0bb530b415dae898e6a7e1` |
| `P4can-No-Reboot-v3.29.3-rmparkbelt-rev3-32m-ota.bin` | 最新固件 OTA，内嵌 dashboard 144 路由，含 apwiper/winkty；已移除 park-belt/away-park | `38d3847371163b585c69a54d5f02d2a79a3ee15a744e232c0a52339f83854e06` |

UI147 解出的独立 HTML（`web/ui147.html`）SHA-256 `f17dcd6d6263620295d5540f7cdf3b45e33b759e4c1a2d04e6c91caacf16dffd`。
它用 deflate 压缩后的内嵌 JS 实现 REAL 模式（检测 `window.webkit.messageHandlers.p4` 后发 `/api/state` 与 `/b/api/*`）。
README 截图来自 Chromium 的离线 UI147 页面，不是真机截图。

## 自有补丁

- `web/p4wifi-ui.css` / `web/p4wifi-ui.js`：新增“Wi-Fi 数据通道”行与底部弹层；只调用 `/wifi/probe`、`/wifi/set-host`。
- iOS `src/P4WiFiTransport.h/m`、`src/P4WiFiInjector.m`：WiFi HTTP 传输和 PanelController swizzle；`/b/api` 直达 HTTP、失败回 BLE。
- Android `android/java/.../P4WiFiBridge.java`：同类实现；经 apktool smali hook + `classes2.dex`。
- 官方 UI147 页面没有修改其内部业务逻辑；只在下文加入独立 style/script，并在设备页动态插入一个 row/弹层。

## UI 147 中最新固件项目

`/api/apwiper/stats`, `/api/apwiper/update`, `/api/winkty/stats`, `/api/winkty/update` 都能在 UI147 的内嵌脚本中找到。
新的 rmparkbelt 固件 web 后端中也含这些路由；它移除了旧的 `/api/park-belt/*` 等，UI147 没有这些旧路由。

## 备注

- 3.17.3 旧版本（原版 3.17.1 HTML 深度改造 + 固件后台 iframe）仍在本仓库历史 / 旧 release 中；新工作从官方 4.0.07 app shell 与 UI147 起算。
- 官方 UI147 JSON 的 meta title 仍是“P4-CAN · iOS 交互预览”（作者沿用的预览 metadata）；REAL 模式在 App 内由 bridge 触发。它不是占位假 UI——`REAL=true` 时会用 `/api/state`、`/b/api/...` 真实数据。

## 4.0.09 增量（2026-12-25）

- 水豚噜噜主题：原创建模的本地 SVG（`web/p4capy-scene.svg` → base64 嵌入 `web/p4capy.css`），灵感来自公开可见的高德“水豚噜噜”奶油色小镇/水豚氛围；不包含或复制高德素材。
- 主题代码：UI147 内嵌 JS 压缩包中仅修改皮肤注册与选择器（`CLUSTER_WATER`、skin 17），加上 `data-skin=17` 映射；未改其余 17 个 skin 的渲染。
- 高级工具：设备页新增一个按需打开的全屏 iframe，目标为固件提供的 `http://<host>/` 原始 WiFi 后台；该页不随包分发。为了它能加载，CSP 在 `connect-src 'none'` 后追加了 `frame-src http: https:`；其余 CSP 原文不动。
- 修复闪烁：将 `p4wifi-ui.js` 中每 600ms 的补行 `setInterval` 改为 `MutationObserver`（在同一次渲染后 microtask 补回），并在插入后只对新增行调用 paint。
