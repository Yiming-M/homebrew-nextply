# Nextply: suggests your next move in Duolingo Chess, using a chess engine on your Mac.
# Tap repository Yiming-M/homebrew-nextply: brew install --cask yiming-m/nextply/nextply
cask "nextply" do
  version "1.0.0"
  sha256 "05ac6c51bea184210a44d0e1a0224bd7b602bd51c82144b1df85cd7a5a87e8ff"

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
