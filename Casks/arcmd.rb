cask "arcmd" do
  arch arm: "arm64", intel: "amd64"

  version "0.8.4"
  sha256 arm:   "3819b921a42572126f78f89b339a0ed189a068068bb0ef9e1153821c9060c313",
         intel: "8005c9e655b890e8b76d8ed67ad7fee917e819a728a5a5ea1b68dfeefab4e770"

  url "https://github.com/Ciao1019/ArcMD/releases/download/v#{version}/arcmd-#{version}-#{arch}.dmg"
  name "ArcMD"
  desc "Native Markdown editor"
  homepage "https://github.com/Ciao1019/ArcMD"

  auto_updates true
  depends_on macos: :monterey

  app "ArcMD.app"
end
