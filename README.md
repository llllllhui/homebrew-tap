# Homebrew MyBrew

`llllllhui/mybrew` 是一个用于分发第三方软件的 Homebrew Tap。

## 添加源

```sh
brew tap llllllhui/mybrew
```

## 软件包

等待添加首个软件包。命令行工具的安装规则放在 `Formula/`，macOS 应用的安装规则放在 `Casks/`。

软件包发布后，可通过全名安装。将命令中的 `package-name` 替换为实际包名。

```sh
brew install llllllhui/mybrew/package-name
brew install --cask llllllhui/mybrew/package-name
```

已安装的软件可以在刷新源后升级。

```sh
brew update
brew upgrade llllllhui/mybrew/package-name
```
