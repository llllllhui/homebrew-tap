cask "arcmd" do
  arch arm: "arm64", intel: "amd64"

  version "0.8.3"
  sha256 arm:   "9a6ab73bc8f2060b16b71460a95ae878d771982b1463a9a7f92f356f5c44de5d",
         intel: "b9e2d87cfdb3db26a807dd825af5ac97c51c19f7bb85a93a14ba688e9775ae04"

  url "https://github.com/Ciao1019/ArcMD/releases/download/v#{version}/arcmd-#{version}-#{arch}.dmg"
  name "ArcMD"
  desc "Native Markdown editor"
  homepage "https://github.com/Ciao1019/ArcMD"

  auto_updates true
  depends_on macos: :monterey

  app "ArcMD.app"
end
