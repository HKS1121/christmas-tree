# 🎄 互动圣诞树（在线版）

- **线上地址：<https://hks1121.github.io/christmas-tree/>**
- 手机直接开这个网址就能玩：底部 5 个按钮切形态，单指拖动旋转、双指捏合缩放，点「设置」拉开抽屉改祝福语 / 字体 / 音乐 / 粒子密度。
- 摄像头手势需要点「允许」：张开手掌＝散开、握拳＝聚合、拇指食指捏合＝抓照片（距离 20–30 cm、光线充足）。没有摄像头也完全不影响键鼠操作。

## 手机上打不开摄像头？

- 微信内置浏览器可能不弹授权：点右上角「···」→「在浏览器打开」。
- 必须 https（本站就是），局域网 http 地址浏览器一律不给摄像头。

## 和原版（Hwescon/christmas-tree-v17.6）的差别

1. **依赖全部本地化**：three.js 0.160 + 9 个 addon、MediaPipe tasks-vision 的 wasm、7.8 MB 手势模型、5 族字体都在 `vendor/` 与 `assets/` 里，不再依赖 jsdelivr / Google 模型仓库 / Google Fonts，国内网络不会再卡在 `SYSTEM INITIALIZING`。
2. **修好了字体从未生效的 bug**：原版把 `@import` 写在 `body{}` 之后（CSS 规定 `@import` 必须在所有规则前），整行被丢弃；现改为 `<link>` 加载本地字体（含 Ma Shan Zheng 92 个中文字集分片）。
3. **摄像头被拒不再拖死手势模块**：原版 `await startCamera()` 在 `try` 之外，拒绝授权会让整个手势模块抛错且无法重试。
4. 单文件 `index.html`（无构建步骤），另有 `server.mjs` + `启动圣诞树.cmd` 供本地离线运行。

## 本地离线运行

```powershell
node server.mjs 8123 --open     # 或双击 启动圣诞树.cmd
```

`file://` 直接双击 `index.html` 也能出树，但浏览器在 `file://` 下不给摄像头，手势不可用。

## 目录

```
index.html                页面本体
vendor/three/             three.js 核心 + 按需 addon（9 个）
vendor/mediapipe/         vision_bundle.mjs + wasm + hand_landmarker.task
assets/fonts/             5 族字体（字体清单 + woff2 分片）
server.mjs                零依赖静态服务器（本地用，Pages 不会执行）
```
