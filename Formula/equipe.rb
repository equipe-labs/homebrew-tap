class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.265"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.265/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "cf8742a87a8333c63148494fb785e7dd3cbc4e767c981d28de4fa2abb996f1ab"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.265/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "12c979f7fb8505463d7147c914d8d69a4b1bff015a2087f8cbc91642bfe164a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.265/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cf728f945aed6819cc6a5c9b6bd260f9e8c009eae695921aa2f47e8f6956a440"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.265/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "da8ff7c883d2c558328f948ceec11828e432b8daef796e54a752d741f0f443bc"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
