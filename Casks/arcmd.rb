cask "arcmd" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.1"
  sha256 arm:   "13be3b2e8e62b19d86433cb48cd449ef500709cb6faf7d12f61555f027ebf0ce",
         intel: "6531fee0c9cefa5c6f2b7cc0eba2f467c5409e571e3dc9aa93fe1bdfabeec153"

  url "https://github.com/Ciao1019/ArcMD/releases/download/v#{version}/arcmd-#{version}-#{arch}.dmg"
  name "ArcMD"
  desc "Native Markdown editor"
  homepage "https://github.com/Ciao1019/ArcMD"

  auto_updates true
  depends_on macos: :monterey

  app "ArcMD.app"
end
