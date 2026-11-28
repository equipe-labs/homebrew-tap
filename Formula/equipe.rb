class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.im"
  version "0.103.222"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.222/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "2f0ded671993e45fa4c302b92c754e9d2cada46b5a1076bdb153c4cc60f2d735"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.222/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "b57e00a0322781a5cf57c2d6070907c9add449c65f81e7c20426c7681e254eea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.222/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ff3f52801d2ea9d7a962212c48a16307b145c80eb4c6bc862e9fc433fc616415"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.222/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d2750a9a2dc1a9721a640f41fb1ec5b93a0729435ce9ccec013ad56404387c82"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
