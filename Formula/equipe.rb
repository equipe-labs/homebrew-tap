class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.246"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.246/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "d4d463579ec53304211dc74e0e769248190624b1a815a5f37e64ac0774b42e4c"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.246/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "ca5bece61affabe58ccd27aa136ce6c4149e5dfb5ab7eab93659bb1ffd246324"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.246/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3e487f74acc03069e626410fb3cdd06c251677b1dd5696168c752eedb412a744"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.246/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b26ef450074dca6d5170601444a5e0a68478f0a9a54c2926d3d7c3a121eddb42"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
