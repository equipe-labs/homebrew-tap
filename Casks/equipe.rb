cask "equipe" do
  arch arm: "arm64", intel: "x86_64"

  version "0.103.264"
  sha256 arm:   "49bbe6556dedd38654fdf0814aa1e0e329a548e245cabb843f5af17618e3d0f3",
         intel: "3d8d1854778d77e41d84dffad97d2deb6e4193282a7bda89659ef2f5f5770500"

  url "https://github.com/equipe-labs/equipe/releases/download/v0.103.264/equipe-#{arch}.dmg"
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
