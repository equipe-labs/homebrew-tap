class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.261"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.261/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "00ee92a315d936d63fa48f55617e324678579f6f20e989d347c1d4660671bfbb"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.261/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "3f8954712c3900e9d3e04ac08d53dd172eb08e6b7ff409ba28187109dd3a6ce0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.261/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0bd9b3efc556936727d9cef001dd645f703b632ff0d8cd75a091756294222da6"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.261/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bdb2df2e75fefd31003cb4bb0b4bf37c3c0ff2bd2e2803fae7bf4219e07694eb"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
