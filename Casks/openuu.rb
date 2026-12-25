cask "openuu" do
  arch arm: "arm64", intel: "x86_64"

  version "0.13.0"
  sha256 arm:   "c28c4403a8ad9612a5611c404fd3f52a240eff20495697d016b9134fc06d5ec0",
         intel: "f022c7f3d84f37a2a9d03c53e6c15baf30a7462ae0766407f3b5068eb8b5d0a2"

  url "https://github.com/onekb/OpenUU/releases/download/v#{version}/OpenUU-v#{version}-macOS-#{arch}.dmg"
  name "OpenUU"
  homepage "https://github.com/onekb/OpenUU"

  app "OpenUU.app"
end
