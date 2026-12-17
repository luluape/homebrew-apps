cask "openuu" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.3"
  sha256 arm:   "17a6c3d86abfa6d97a2ae2cc927d07613ac0cf8b35c81d618799497defe00e99",
         intel: "1db9437f3c412f677e6f7207e528a6e55135d3689d694bb56e865f0a027519db"

  url "https://github.com/onekb/OpenUU/releases/download/v#{version}/OpenUU-v#{version}-macOS-#{arch}.dmg"
  name "OpenUU"
  homepage "https://github.com/onekb/OpenUU"

  app "OpenUU.app"
end
