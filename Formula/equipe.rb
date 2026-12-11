class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.267"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.267/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "dd530df02e12f0d152d16851750367a8aa55bd2f333efbde3072f5a15b870dea"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.267/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "e29a141146944f106d71dacc8e53464ab3b81073f286f69ff34129b19ae9dcf2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.267/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5e7f9912f7347813de6bd6fa265cb70a081617928db37fefcdca3f02afccd8d9"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.267/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fabe2a8dfaff5e3c7fb1aeb194f7fcb809af72d772cc5890864d028c4fb62679"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
