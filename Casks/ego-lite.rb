cask "ego-lite" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.6.5.39"
    sha256 "dec72bc35dfa69dc5b1e9499c11e92d78e422c1d7101bb4da4b08a011d84c62b"
  end
  on_intel do
    version "0.6.5.39"
    sha256 "b7a33aa085560b16f71ebc072c1bc8fc8293fb1e6cc5e272a93aa621c041a023"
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
