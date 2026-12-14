# Nextply: suggests your next move in Duolingo Chess, using a chess engine on your Mac.
# Tap repository Yiming-M/homebrew-nextply: brew install --cask yiming-m/nextply/nextply
cask "nextply" do
  version "1.0.2"
  sha256 "0d4ce86ea109507aef4222f486ac0a3bddc99ac160e8d7643a5088da7718ee1c"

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
    "~/Library/Application Support/Nextply",
    "~/Library/Preferences/io.github.yiming-m.nextply.plist",
    "~/Library/Saved Application State/io.github.yiming-m.nextply.savedState",
  ]
end
