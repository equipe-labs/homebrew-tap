class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.im"
  version "0.103.239"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.239/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "988a708c8d76add3dd58756c3575477bf0f6f2ad3af76646e119f7cad4a33b01"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.239/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "77e9f73b9b63651232becebc6d4e3e4d956fd51479bf3988da5de2aa9853e4ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.239/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "86028a6edb609b30d5b68349748865bbef8cb23803d8b9a9fbabf6269b4f9d6b"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.239/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "23a1975c08c8b48b4adb8c03cf49a27216b6fcf524579a329bfde0ebe683799a"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
