class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.256"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.256/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "5f92e6c9209a6d606ea5b0cada323778a924c34a9131e13591a7014536a5aacc"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.256/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "0bef2269727b6f6711e32a1c6f60354699c8a0e01a7c160df2bd404255070a88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.256/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0bf058ad1f6f783d122c58d716845e1cec8d2b4d7854dd0013693b0c59552c4b"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.256/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d88e2e3be84675c1c5d4a2e391ffdbc7205115fdd7d33e3ec0df0c41190dd802"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
