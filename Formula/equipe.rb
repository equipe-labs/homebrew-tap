class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.im"
  version "0.103.237"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.237/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "d4f1ea84969351498f304e8d7035584bf299e41597512ee89cf4fa464dc8fa3f"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.237/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "ade01ceba6cef453b7f6dc552309924569748cee62cbe194871ca2394fc265b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.237/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "104c9b211313e84c9fd9a25767c148192840fe11d7551455306d6150dbc4c988"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.237/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ce817e1eb8df1e6257ee375ce27294935bf28808e4662de5225b732e59f61027"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
