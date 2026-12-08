class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.258"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.258/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "4b3c13260cee7efcad6228489e2131fc83bfb46ad8262dabb1a2ccbc50fd9dba"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.258/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "569436490c8a58fcaaab966e60e9c6ac2710cfd7a0c1147fc4710836ffd60ac5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.258/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f348d54cf37de34254ebcb5efdc79658a27caa3c3bf02968ee9e250f9d287643"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.258/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ceda86183471e465c98aa32b67383e47d460b4c6ea424b17d984b3df605f6488"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
