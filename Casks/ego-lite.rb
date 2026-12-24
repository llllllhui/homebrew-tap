cask "ego-lite" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.6.6.28"
    sha256 "63147bee357b3d0247dd3d4c1ff1177eed51feb7fceccfe46b87743a59c7dd60"
  end
  on_intel do
    version "0.6.6.28"
    sha256 "c5262262b1c10877483eea48a59572881fa79341ab96c30c5cc6dcedded4751e"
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
