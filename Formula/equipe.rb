class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.im"
  version "0.103.241"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.241/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "36f074a932ffd9330ffde8a465aa946b1942f2664400daa4bb1a4427b8263614"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.241/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "64937d5182f15969d722a719020068e9c8ecd51fedb23a9afdbfbc33276b928f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.241/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cc91d030c8107f4668b5dc8f2928a8441b54db6a4c2555a0bfda53f1ce42950d"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.241/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "03ab2d5951869101641a58ac70c7f98708da14798e6743298cc43b5a772fe43b"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
