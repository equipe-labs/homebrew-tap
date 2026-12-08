class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.260"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.260/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "9cc6335c9396f247fd7fc91e57f70e509f985217de2481f7f3a4649c06350804"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.260/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "ed145083f9916873eb67fe43c743e0972042fb155de783da5b9c93567a3a2394"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.260/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7b3dc48cd5c37b2e0d7407c9e7e046183af5404994c894019adf98e769f0ba87"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.260/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "76abfe147ac75c28f89cbf8490340515fbc531f024d076aac8f56c7e4cca39dc"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
