# Homebrew MyBrew

`llllllhui/mybrew` 是一个用于分发第三方软件的 Homebrew Tap。

## 添加源

```sh
brew tap llllllhui/mybrew
```

## 软件包

### Simple Live

在 macOS 上观看多个平台的直播。安装包来自 [上游 GitHub Releases](https://github.com/June6699/dart_simple_live/releases/latest)。

```sh
brew install --cask llllllhui/mybrew/dart-simple-live
```

GitHub Actions 每 6 小时检查一次上游正式版。手动运行「同步 Simple Live」还会在 macOS 上核验 Homebrew 下载和应用包。新版同步到 Tap 后，刷新软件源并升级。

```sh
brew update
brew upgrade --cask llllllhui/mybrew/dart-simple-live
```
