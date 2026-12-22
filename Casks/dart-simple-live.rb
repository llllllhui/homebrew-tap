cask "dart-simple-live" do
  version "1.13.5"
  sha256 "acfeb4010058fb8edde5ac82abfd51398bc2bcab871c448551915dbf419ff13c"

  url "https://github.com/June6699/dart_simple_live/releases/download/v1.13.5/SimpleLive-macOS-v1.13.5-universal.dmg"
  name "Simple Live"
  desc "Live stream viewer"
  homepage "https://github.com/June6699/dart_simple_live"

  depends_on :macos

  app "Simple Live.app"
end
