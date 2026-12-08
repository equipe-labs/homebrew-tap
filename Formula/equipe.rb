class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.259"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.259/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "f6731ec6231242085c7f5254538de34d275dc293959bd864da4f327727ee668b"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.259/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "fb4272a1378de3f7d596962c700d1c05afc4f9972ee8face7287410f48360fa2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.259/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "74e09f22a81fad6a68daa52480c6572412e9ee3a6e02447c0f9ed61e5f3d2d59"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.259/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "609d7cd765df7fbf42115aebb9b8ae19c93bd66ed44d2fa6f2ff4d0db460abd8"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
