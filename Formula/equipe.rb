class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.im"
  version "0.103.235"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.235/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "3733ed783fbcd332137535a6dc8142942b43b434a83e34d2a8046d8c0ed61524"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.235/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "8eb996e78107b701cf5d902426e22256fa4d9147474a8093b216542c7a6f0919"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.235/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e0e7b47528f33f0f7157c5030cf3482fe6e14cc4145e809a6d9d3eacc607cf1a"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.235/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3f9f7c91fa258525d505d116bce35b34df0661647e3c811688ca5b79ce247616"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
