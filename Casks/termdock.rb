cask "termdock" do
  arch arm: "arm64", intel: "x64"
  
  version "1.30.1"
  sha256 arm:   "798282cc0a36197162689cb06cb573241c4b890248b412f879e87b4da2dfc2d0",
         intel: "95356daf572e5c76b220b3f6534dd2a883628f744a5941b4a161171621d4ad20"

  url "https://github.com/termdock/Termdock-issues/releases/download/v1.30.1/Termdock-#{version}#{arch == :intel ? "" : "-arm64"}.dmg"
  name "Termdock"
  desc "AI-Powered Terminal Integration Platform"
  homepage "https://github.com/termdock/Termdock-issues"

  app "Termdock.app"
end
