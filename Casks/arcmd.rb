cask "arcmd" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.4"
  sha256 arm:   "002f125f0ad6a74074710dfd9e12d3713aa8ac28ec4dbdf159e89f66675b5aec",
         intel: "225c48c3e5dec1d5400071dfb275b7f8f6ce193b93b6f37f911c03ac37cbc02c"

  url "https://github.com/Ciao1019/ArcMD/releases/download/v#{version}/arcmd-#{version}-#{arch}.dmg"
  name "ArcMD"
  desc "Native Markdown editor"
  homepage "https://github.com/Ciao1019/ArcMD"

  auto_updates true
  depends_on macos: :monterey

  app "ArcMD.app"
end
