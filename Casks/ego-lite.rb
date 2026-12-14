cask "ego-lite" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.6.5.32"
    sha256 "49f1c22f63a77e482f710cf94a055cc4bcdf08c3c7b3b477c21ccfa95e79bfe1"
  end
  on_intel do
    version "0.6.5.32"
    sha256 "e8f5d1bd3e690e29d21b3e02f3b3e299a94252bbe791502774b426ba22808ffc"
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
