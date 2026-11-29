class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.im"
  version "0.103.232"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.232/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "f9929137f39743e03c88420cf2fd8277b1995e14e4867a535c09cb9a5b816c8d"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.232/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "cbaaee02a92f67a30b2805cfb015c978be47d144ae858203f402ef6643625402"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.232/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b7a831675c98ca701d57e85d84fc26dd3b58bd66c7957220e92d0efe454700da"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.232/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "19742dcd63bbb78ca11c47006bc63857025a9037a190908b8f28253ccad9f16e"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
