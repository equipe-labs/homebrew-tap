class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.263"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.263/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "da91dfb5a5c03ebb6fbb7e2c0a9d7d53f99b7b31963a07e090eaedb7e18aa10c"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.263/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "fac9e17183271a0265c22d5f7f4e99d23a7b40eaf1ee47f1b123caf9535b3cbc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.263/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2b99300fe79e0ebabb8e4f48cda97f1abda71f9e6b4adb1c9641cd11b0181f6d"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.263/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2fc3ac7c4cdd576e2453ab584f76d87f17eac5e117ec0bfd9709e6cf3ecfbfa4"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
