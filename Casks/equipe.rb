cask "equipe" do
  arch arm: "arm64", intel: "x86_64"

  version "0.103.261"
  sha256 arm:   "b71aaffb09899f655c34b5bca5a57a2e2b7d77af7a07b70cdc8a9716cd623f60",
         intel: "daf23d09ecb24e85db2a431f58f8330bd93edb558f4fd4bb1ff1fc34ce2cbd03"

  url "https://github.com/equipe-labs/equipe/releases/download/v0.103.261/equipe-#{arch}.dmg"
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
