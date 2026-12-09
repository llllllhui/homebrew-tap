# Homebrew Tap

`llllllhui/tap` 是一个用于分发第三方软件的 Homebrew Tap。

## 添加源

```sh
brew tap llllllhui/tap
```

## 软件包

### Simple Live

在 macOS 上观看多个平台的直播。安装包来自 [上游 GitHub Releases](https://github.com/June6699/dart_simple_live/releases/latest)。

```sh
brew install --cask llllllhui/tap/dart-simple-live
```

GitHub Actions 每 6 小时检查一次上游正式版。手动运行「同步 Simple Live」还会在 macOS 上核验 Homebrew 下载和应用包。新版同步到 Tap 后，刷新软件源并升级。

```sh
brew update
brew upgrade --cask llllllhui/tap/dart-simple-live
```

### ego lite

面向 AI agents 的 Chromium 浏览器。支持 Apple Silicon 和 Intel，安装包来自 [ego lite 官网](https://lite.ego.app/)。

```sh
brew install --cask llllllhui/tap/ego-lite
```

GitHub Actions 每 6 小时同步官方 CDN 的浏览器版本和 SHA-256。浏览器也能自行更新。如需通过 Homebrew 升级，可运行：

```sh
brew update
brew upgrade --cask --greedy-auto-updates llllllhui/tap/ego-lite
```

### Clash Verge Rev

基于 Tauri 的 Mihomo 桌面客户端。支持 Apple Silicon 和 Intel，安装包来自 [上游 GitHub Releases](https://github.com/clash-verge-rev/clash-verge-rev/releases/latest)。使用完整包名即可选中这个 Tap 的 Cask。

```sh
brew install --cask llllllhui/tap/clash-verge-rev
```

GitHub Actions 每 6 小时同步上游正式版和两种架构的 SHA-256。应用也能自行更新。如需通过 Homebrew 升级，可运行：

```sh
brew update
brew upgrade --cask --greedy-auto-updates llllllhui/tap/clash-verge-rev
```

### ArcMD

原生 Markdown 编辑器，支持 macOS 12 及以上的 Apple Silicon 和 Intel Mac。安装包来自 [上游 GitHub Releases](https://github.com/Ciao1019/ArcMD/releases/latest)。

```sh
brew install --cask llllllhui/tap/arcmd
```

GitHub Actions 每 6 小时同步上游正式版和两种架构的 SHA-256。通过 Homebrew 升级时运行以下命令。

```sh
brew update
brew upgrade --cask --greedy-auto-updates llllllhui/tap/arcmd
```

上游 macOS 包使用 ad-hoc 签名。首次打开时，macOS 可能要求确认。 [上游签名说明](https://github.com/Ciao1019/ArcMD#获取与从源码运行)
