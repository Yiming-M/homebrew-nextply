# Nextply: suggests your next move in Duolingo Chess, using a chess engine on your Mac.
# Tap repository Yiming-M/homebrew-nextply: brew install --cask yiming-m/nextply/nextply
cask "nextply" do
  version "1.0.1"
  sha256 "535cfd305ddd333610e8ec1d9fd0507385f9a5ebbee1164c81df5d742056b676"

  url "https://github.com/Yiming-M/nextply/releases/download/v#{version}/Nextply-#{version}.dmg"
  name "Nextply"
  desc "Suggests your next move in Duolingo Chess using an on-device engine"
  homepage "https://github.com/Yiming-M/nextply"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Nextply.app"

  zap trash: [
    "~/Library/Preferences/io.github.yiming-m.nextply.plist",
    "~/Library/Saved Application State/io.github.yiming-m.nextply.savedState",
  ]
end
