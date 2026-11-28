class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.im"
  version "0.103.221"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.221/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "4ac25cca9dc9f6bcb9190eae1b248b7dae1b84c72c9195243a37139299b132ff"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.221/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "8f83b60f83ec4a23f1101dac0163413c492fdf03b27aa402b92adfbb0694df07"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.221/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7bc05e6a93bd16a27398826506a0c5c5f8cd419e343a2efd9d85e40b13aa006d"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.221/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c07546fc5a929d69769d08dd99c5bff33cab9c75ca9885d96eb41c668331fad1"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
