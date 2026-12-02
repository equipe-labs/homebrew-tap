cask "equipe" do
  arch arm: "arm64", intel: "x86_64"

  version "0.103.245"
  sha256 arm:   "79302d04970b2a396aaee3b7b0eb757a3249f262af34d74122598508f0247454",
         intel: "66beee53de9b5af8a046a3f83edc437b16a51d065874564ec8bb445a40aebdff"

  url "https://github.com/equipe-labs/equipe/releases/download/v0.103.245/equipe-#{arch}.dmg"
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
