class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.257"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.257/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "1b74833bb5ff86dcbd7ff382b11c060fa86f39444ec3c0abc64b31471e6eeda4"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.257/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "ced7c3580867eabdf954f8199074179ddf80c8b4900b80e46c989ad42cb69b14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.257/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "166db7d799332b2e76f8047a05ee3fa62e13aeb4326f29a99154cb30ff3776be"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.257/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "566a477cab6c27ecceee8dd45c8e1c9441d538677d2e88f610127fb93e28327a"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
