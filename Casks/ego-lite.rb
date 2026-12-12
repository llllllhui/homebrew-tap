cask "ego-lite" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.6.5.30"
    sha256 "1c807f4f72482551fd2a61f5efaf9f525170b9927f6f7f096b331d2aa0f5d035"
  end
  on_intel do
    version "0.6.5.30"
    sha256 "a2f8ef5448ee953c2a1737ffca90de9966d3bbdc242e74edb88af273fb33735b"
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
