class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.im"
  version "0.103.244"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.244/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "a2861aa8b1dab4b5c59f3f26e8212925e80c9860cf286b5845b8eedb3da3cadd"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.244/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "0460bf6fdd3ee980a2139bcfa7120c816ac1a04b6d53c54bf495c1cdb91f38f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.244/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ba6f45a3891205762730cd9ebe5b9cab7429c6ae7d5f6d7462b129d04ff2066c"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.244/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4e89014bdadba49b77a1faad90dd42c64ba2135d46b7da2cd342e45defc1fbe7"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
