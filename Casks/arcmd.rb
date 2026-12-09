cask "arcmd" do
  arch arm: "arm64", intel: "amd64"

  version "0.8.1"
  sha256 arm:   "9325d10f016f724244c88074c7d48cc6dd2f939755e201dc342e3fb6ce70b86c",
         intel: "a86c5f2e72174179dbc83ce6ca6048781c97851aeffc4743771a3c3284de2900"

  url "https://github.com/Ciao1019/ArcMD/releases/download/v#{version}/arcmd-#{version}-#{arch}.dmg"
  name "ArcMD"
  desc "Native Markdown editor"
  homepage "https://github.com/Ciao1019/ArcMD"

  auto_updates true
  depends_on macos: :monterey

  app "ArcMD.app"
end
