class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.264"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.264/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "4bd62a2cb0138a5b97f7994cd7e481bc29c872a11a50885f00c550a50de58dfc"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.264/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "84fad0f423f0c2ee148a1d0bd7872f90915a241035319f7f69c22995ad30d6f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.264/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bb616a6657358a465794287662c36cc622a4d9e9f7cf9df91fca67fa644ede31"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.264/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b8a7be47d445facf6a4bad2371dff16ccf429d54b01d74f13fb77404b458695e"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
