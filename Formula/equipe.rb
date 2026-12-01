class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.im"
  version "0.103.238"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.238/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "784b5e55114d4e2e742b1c39f976547590692a74371611bfc6cbd4813ae5ad7f"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.238/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "e081f4259c5b34672a44fad27e10d43563f24f6fd5ef4f562cf02ea274d108a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.238/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2ab36a6d3a539439ae80e418f3d6ed32730164d532ccb2e6d8abe923902b2af4"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.238/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a69cf81210d23328d96d4073efaee4c3e3c2d709dc36adcfd52667512b7bfc63"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
