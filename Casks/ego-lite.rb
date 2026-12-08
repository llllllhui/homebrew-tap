cask "ego-lite" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.6.4.33"
    sha256 "e84c8f86afd536dbcac3928822709fb57f4b67939dc043a974b05f21eb7c18fb"
  end
  on_intel do
    version "0.6.4.33"
    sha256 "d251133ebf65a3df8b239cc745cc0937e0c82b2c095fd2957fd40aca4d3f1374"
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
