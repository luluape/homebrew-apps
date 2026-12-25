cask "tailremote" do
  version "2.5.0"
  sha256 "e780b849468e54363d3a807a5ef2b40660500294c6c65d3647f81fbfb2846d69"

  url "https://github.com/LewisOrton/tailremote/releases/download/v#{version}/TailRemote-#{version}-arm64.dmg"
  name "TailRemote"
  homepage "https://github.com/LewisOrton/tailremote"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "TailRemote.app"
end
