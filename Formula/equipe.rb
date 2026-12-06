class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.255"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.255/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "02e8a6d1aa843126ccf5425a8cf6feeca7c61cdd90211f130209a45c238a07f7"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.255/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "dc75b313a706d40ea3d13b6f5d14252c0c2eb5cc0a810980d8158224847f642d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.255/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dee0dd30caf3d14e437eff9ea92565f3305e942c3883f4787ba1d8f5729ba31a"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.255/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "637f07940111223f907f41b38efa684785e7f7a2d6c4833107041b6d37116143"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
