cask "ego-lite" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.6.5.26"
    sha256 "d9b5ff3f5e1192971892da647f628f1f9c7ab2835576a98a7ee49ffbfac288a8"
  end
  on_intel do
    version "0.6.5.26"
    sha256 "b6b3a6fc395dac1e40201b88de82cfb7af526d43dd0a46345d5cee56753c46a6"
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
