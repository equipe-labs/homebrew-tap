class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.253"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.253/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "91f739416b470787c04439cf740a044d4e9a6ea5e0e7c0f7a5794f78d27f1970"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.253/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "c7a4aa083f4c06a770e1eaf52c4b164de79316f55f9056e56f7dc464d14c35c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.253/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d0e17967de50f10d6bb4b33aebad913ce3a4db47a486c6d49a5bf198bfc35063"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.253/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "084f1ec90ffd9a896eae3979b3f46f733e1b077adbbb70457801ec5872d67714"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
