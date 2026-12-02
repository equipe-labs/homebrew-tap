class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.249"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.249/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "890b7197208526195fb225406ffa9529df1aed734a7ce64212bf405cc3946c85"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.249/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "d13f48f1efcff8d8f872007b2b6286d3633b7beb8cf7ac04e2b5a239c90d5c7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.249/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d766c57d93854a6a981919de945e4e77cf718ae7d742078a87ee3106305ba458"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.249/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "61bc4bf00ac19982beef9322b30a388db97db7dd4c081ed1379b4a62e1e7513c"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
