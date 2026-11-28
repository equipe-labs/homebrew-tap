class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.im"
  version "0.103.224"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.224/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "986189a319d40f9289a5b16ae89a531251e7784abde70b477166da25648033b9"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.224/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "803e1011e23cf4efd917698b8f41414b26a5af41f7344b2a2d26361bf8e6e3aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.224/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c593afc77836b954e9ff436aa09c8220a180a64a727f75096e8939699bb36969"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.224/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5a28ac436704038c547a41994a6df81e229c8504dd3649599046b7bab8d5a054"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
