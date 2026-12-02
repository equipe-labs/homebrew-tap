class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.250"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.250/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "cb7289b2b4b9b9a0de0572cbba19653f07b0a4e65030f8f9f931cda7aacc1088"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.250/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "31a4101279a32b3434a0fb03aa7fe1382eb69d218d914b97cdbd7f0208e73d20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.250/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "069cf1f1766c3abe7a27167f2990456aade3ad0c4b4f9b0344d137295099e212"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.250/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "37fac53426d4c8f9197739554b1b3162f2d123af6cc4d1e6ba0360e14ac9546d"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
