class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.266"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.266/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "4381afb4c32fce4821b9caf2c5d1ed5516d106d5e9e1deef068b101e304aa305"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.266/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "989476d1e761fb20c0b80bb6e7c2fb0e54f27de8593fe388444b0b4f8f938f87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.266/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "607ea9d556ba86f5db285168d562ed0eed09f6a78e8ebbdd3ca382004f7dd063"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.266/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5d533839e75916699115fbac550a4f437cf2a2bd9ca67708f6e323d5648624be"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
