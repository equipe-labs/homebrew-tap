cask "equipe" do
  arch arm: "arm64", intel: "x86_64"

  version "0.103.265"
  sha256 arm:   "5af913069a9222c1eecd4b2f82943006f5e3169135941f61e6e2a6c2f77e3390",
         intel: "9eb31bec8880d8594cf59715afb1fb0ea1bfbdf4aa24d5aa58ceed96de3d1d88"

  url "https://github.com/equipe-labs/equipe/releases/download/v0.103.265/equipe-#{arch}.dmg"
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
