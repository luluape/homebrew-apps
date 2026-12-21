cask "openuu" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.5"
  sha256 arm:   "c8c8b01cf71f806059802be34a973fdc65b2eee30c663047f51c8bc061d795a1",
         intel: "08cfe49e6a574c10bf040b9ded1741f807aca894be2add810d67f03e1f245130"

  url "https://github.com/onekb/OpenUU/releases/download/v#{version}/OpenUU-v#{version}-macOS-#{arch}.dmg"
  name "OpenUU"
  homepage "https://github.com/onekb/OpenUU"

  app "OpenUU.app"
end
