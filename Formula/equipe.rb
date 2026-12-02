class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.im"
  version "0.103.243"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.243/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "fc059c5aad53e31941ca8da19ab8f0ea645c9594b2fdd5d105b6c59598cf93d5"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.243/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "47738f0a43c513b98306ffbab6bbaae56bc1cca55bb9ffecbb0a0bb7853d64b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.243/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cff0a74b48e54e14ea0ee1fbb17bc2500b14d9498bd2b4513cfc761b0590d9a3"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.243/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "997b3802e721cfb330f389558d99f8c6b369345d3c7679f4c4287ff611df2f1f"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
