class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.252"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.252/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "9fac86b44c7a2a0d3d3a642c7237a383428731ef2077e18e6efd4992355005e2"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.252/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "d876697399525169c9d4795943b495992c30032cba2cea5df743589bd9b0ecc5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.252/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "06bc9512c4cadca26d5b330c68c10c3cfd88f4b8bd7e4180b0e2c2b4fe56a871"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.252/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4c418e5be92f685a4514a5fa2c4f8a72b8580dc6ad7dffa4f0e6005c6d721bd8"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
