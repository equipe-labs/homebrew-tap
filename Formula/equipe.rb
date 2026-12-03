class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.251"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.251/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "da5ab856231ec526093eb3f15ef07a931493e6b040f2d48311421f3eb49f6551"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.251/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "42764137c1f723e7beee5ffa5921bbb1ec3b7e770af17860e4b7841048bffb17"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.251/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ad81fdae0c9848774c119a1672983ceda1533271d0cfdad5b280e03414ebecd1"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.251/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "997324544323323afea37b9bf109662bf6784e7987fae4ba91f0ddde3b02d039"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
