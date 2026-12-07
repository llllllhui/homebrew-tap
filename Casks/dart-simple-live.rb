cask "dart-simple-live" do
  version "1.13.4"
  sha256 "dbe62debe3ee1025196ebef46085561e13ba9271b0d90a8754566929cd01f32e"

  url "https://github.com/June6699/dart_simple_live/releases/download/v1.13.4/simple_live_app-1.13.4%2B11304-macos.dmg"
  name "Simple Live"
  desc "Live stream viewer"
  homepage "https://github.com/June6699/dart_simple_live"

  depends_on :macos

  app "Simple Live.app"
end
