cask "termdock" do
  arch arm: "arm64", intel: "x64"
  
  version "1.30.0"
  sha256 arm:   "c4e2c814181d07cf97b364c6dec61dcc08c30e7929f31953cf034648bd0089ba",
         intel: "2c4b59757729268419355d4a0a0e991aa3d3594a49ce42469a8252d4ce3abb4d"

  url "https://github.com/termdock/Termdock-issues/releases/download/v1.30.0/Termdock-#{version}#{arch == :intel ? "" : "-arm64"}.dmg"
  name "Termdock"
  desc "AI-Powered Terminal Integration Platform"
  homepage "https://github.com/termdock/Termdock-issues"

  app "Termdock.app"
end
