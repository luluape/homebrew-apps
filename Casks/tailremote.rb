cask "tailremote" do
  version "2.4.0"
  sha256 "cdb451530676cd4165689255e458a2f9115ac8e3b100227eefc77e3224fec451"

  url "https://github.com/LewisOrton/tailremote/releases/download/v#{version}/TailRemote-#{version}-arm64.dmg"
  name "TailRemote"
  homepage "https://github.com/LewisOrton/tailremote"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "TailRemote.app"
end
