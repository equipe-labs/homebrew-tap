class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.im"
  version "0.103.240"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.240/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "2c883fe4e47018110212153d8dc743e2e5b11872ee29ab53a26559d615205f43"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.240/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "25e7d07fcbeeb7d810dd9af961dcd05c2d472993e4b83a4cb6c40675530640e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.240/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b3011845b2b469437d885cbb0615d5816d6b1a4b17af8029e7bd716bbe68625c"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.240/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5f050cc961ecf3183914f10c5ccd4e89f502e93a1cf76eb07bef72e7d240039b"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
