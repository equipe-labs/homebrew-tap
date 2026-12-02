class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.247"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.247/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "be3e7749d71a6e131d497c9edb46fb4966b04be9338bcb9ec3e613b079765568"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.247/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "7900b225f84f201968bf553e8c226453b9b478bf02d296cd31ed1dc069a097a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.247/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f13e563d98ae06f28f20062d1e373bab21fc1b4029f071a645e0f1ef9ae35601"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.247/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9ed1d2ab33111695649fd494bf9e77e8b57d94ab7243892b93cb72a57b5c6856"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
