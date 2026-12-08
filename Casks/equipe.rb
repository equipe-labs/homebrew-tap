cask "equipe" do
  arch arm: "arm64", intel: "x86_64"

  version "0.103.259"
  sha256 arm:   "d9478ff64139dcb9fd878d8be14ccacafac2c7c24ae47cd8921f64c428add9dd",
         intel: "5b4d8266fcd32df62bd8648a9805125315c1ae939c39b9d500bc30a76a415909"

  url "https://github.com/equipe-labs/equipe/releases/download/v0.103.259/equipe-#{arch}.dmg"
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
