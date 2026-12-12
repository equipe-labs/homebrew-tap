class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.268"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.268/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "2fae1b772182c42ddfd2e05e3e6f71301b962447a2f82b7b1386cc385f1408d3"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.268/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "a602eb0c0c6e3d4c5c5ed75b563a3f0f65cef73dcb1e8c9f07ac3c7280993b64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.268/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5fc287b74ef5562ed08451d09b272f3bbf5d656aab1458e3d37d2f793635a4d7"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.268/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "58d37b4614024e527598b65f03bc1022b2b167465df99aadd1827ba2e1a7028f"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
