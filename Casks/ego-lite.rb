cask "ego-lite" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.6.4.31"
    sha256 "d2d34d6fa46c29e44d11609cb03b1941ddec760b03082557a2f74cb745726040"
  end
  on_intel do
    version "0.6.4.31"
    sha256 "365da3aa21170c8be8035a3e5f195fd788f8eb93cee04ce2b09ac3778fc000ce"
  end

  # The CDN serves the current build. The query gives each checksum its own cache entry.
  url "https://cdn.ego.app/setup/macos/#{arch}/egolite.dmg?sha256=#{sha256}"
  name "ego lite"
  desc "Chromium-based browser for AI agents"
  homepage "https://lite.ego.app/"

  auto_updates true
  depends_on macos: :ventura

  app "ego lite.app"
end
