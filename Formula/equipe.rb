class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.254"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.254/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "ac282099e8d261368f6dd818d78b459346916980a320c784982392beff8277d9"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.254/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "9ec3a86800a36dc2b5675060277512d179b3171178368600c7c1d8dd5e1c48b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.254/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "03f55dd109c67537c75df68daec3465b2b9bf58ee5ce00ed19c9a665fd4f1d73"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.254/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "def560f01146d4b05b008079dc191784367408d145bac0005018ac7899226c8e"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
