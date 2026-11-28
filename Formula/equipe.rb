class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.im"
  version "0.103.227"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.227/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "41172d06f293a1576a3b47925df781737d3f4883e413a6f3b367dc44620b9ede"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.227/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "c07cced27c8f8ec22a4bf71f26ece369989f001d29d4b445bc068ba57b2b635d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.227/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ea85eeb63125f3292d5dee46a55e54c664e97245aa6076c9fec473d319a83e6d"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.227/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a43a62b6e394a737be1d5b8d7b208702f97d216a716adbd86d2fb7c8f3960c4c"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
