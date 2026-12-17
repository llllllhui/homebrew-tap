cask "ego-lite" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.6.5.36"
    sha256 "d85da758dbfb29a2fc1b284401e5c1a7bb175ab7f3eaae95882e49024cc47ae6"
  end
  on_intel do
    version "0.6.5.36"
    sha256 "5638f33d2cf3ca5d10c19d2bc2ae10783ac14ad07c774aaa6b21065f6f3b7c5b"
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
