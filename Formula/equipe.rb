class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.245"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.245/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "66c5bedf84cd498f6985bed4d619de8606401af48170dcdc538117590c9d2b42"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.245/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "6cc9f1d5c20d1dec59feb233b61b71ea6b2750992d77a657e962635ea24859d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.245/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7fb097fb73b806ae736fca14ab70284b89c9a248ffdbd9ace1e23f31c6fdc777"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.245/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "53af1c2c56b154d13960f2e8830e5aba09e4be4d86767b0be30869003bff5312"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
