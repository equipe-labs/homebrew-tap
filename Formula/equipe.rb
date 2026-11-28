class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.im"
  version "0.103.223"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.223/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "243d778d9473b7416258e4f20149f33cd394fe145560960ea302e97926d165d7"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.223/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "5254d0a2b85411c16d99da2968972fcdd6b8cb2c2938baeb7fc41b51f85559e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.223/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3cdb43756633fb6c6e89a1f4028c80086647408785d7ca0105824185d81050ac"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.223/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c47fb2cff2c7346258388569b27377142fc34403dee48df73de2182ac21abcb6"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
