class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.im"
  version "0.103.228"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.228/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "f0358c035bd808e63193ed3a29454487d21c55d81b94115cdab9b2642df7393b"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.228/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "8163d3576e2de81dddb2a2582a96e6d065fddada3a30f7d9e26f560f388cfe1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.228/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ffacdda4233d44e047454c9a0a878687cf01069e4f6b16a77d838d845fa3cd1c"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.228/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4a1c2c7e6502032611b5afa16f4b98fe2d667fb58d5abf4f68f3234302e471e7"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
