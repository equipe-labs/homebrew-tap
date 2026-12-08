cask "equipe" do
  arch arm: "arm64", intel: "x86_64"

  version "0.103.260"
  sha256 arm:   "749949c176e094c5f5b34665e991d6aec5a4326bf1d1b7f87b1e527696d9aa11",
         intel: "a2e67d5ed9ca8520304e3a29ca2a2975d041faf66034471479642d2cc02a4026"

  url "https://github.com/equipe-labs/equipe/releases/download/v0.103.260/equipe-#{arch}.dmg"
  name "equipe"
  desc "Desktop app for a squad of AI agents on your own Claude Code and Codex plans"
  homepage "https://equipe.app"

  auto_updates true
  depends_on macos: ">= :monterey"

  app "equipe.app"

  zap trash: [
    "~/Library/Caches/im.equipe.desktop",
    "~/Library/HTTPStorages/im.equipe.desktop",
    "~/Library/Preferences/im.equipe.desktop.plist",
    "~/Library/Saved Application State/im.equipe.desktop.savedState",
  ]
end
