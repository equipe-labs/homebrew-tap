class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.im"
  version "0.103.234"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.234/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "fe17d722198a0431f5140b0a134b2983286e44d3cc3bdf11cc1f81c6bce6191c"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.234/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "51e5feb48a5eb07076d969d32a05d63c44e7f0e87f63cfc8332fb989c34d44c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.234/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2ae65b0c0e3332e75065a25b8c88106467d26643049f9b501e887b65f2ca30df"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.234/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "10a257f2eb538eaed54b713da2a3c86d31bc4c913fb5afb7ff63b6f0fe4cd7eb"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
