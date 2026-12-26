cask "tailremote" do
  version "2.5.1"
  sha256 "872f186e9733a88fcfa41b5e506c01239c2e3f7a4322173bd8d2d197c25d3c17"

  url "https://github.com/LewisOrton/tailremote/releases/download/v#{version}/TailRemote-#{version}-arm64.dmg"
  name "TailRemote"
  homepage "https://github.com/LewisOrton/tailremote"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "TailRemote.app"
end
