cask "termdock" do
  arch arm: "arm64", intel: "x64"
  
  version "1.29.0"
  sha256 arm:   "a2dd7e7b3836872c5169659f3962ef87166e07e28cee5b07028d32c3a2ff123c",
         intel: "3746f10f8454bdf91dc9ca8c639802e49f44131e832f61e45c8de39ef1bc3f18"

  url "https://github.com/termdock/Termdock-issues/releases/download/v1.29.0/Termdock-#{version}#{arch == :intel ? "" : "-arm64"}.dmg"
  name "Termdock"
  desc "AI-Powered Terminal Integration Platform"
  homepage "https://github.com/termdock/Termdock-issues"

  app "Termdock.app"
end
