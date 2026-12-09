cask "equipe" do
  arch arm: "arm64", intel: "x86_64"

  version "0.103.262"
  sha256 arm:   "31ecd316e4b88dce739a4738683f24005596b10010873af383722d9ca698d450",
         intel: "b444281274e8737d071c2d62f53f9d2d33b35bd876be5010cb676d2dc2471fa2"

  url "https://github.com/equipe-labs/equipe/releases/download/v0.103.262/equipe-#{arch}.dmg"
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
