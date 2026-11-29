class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.im"
  version "0.103.233"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.233/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "0d1fa92503f3c5a5fc5671b94aecbfc93cd4fab5f24b77e79a156042ce9de3d5"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.233/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "ea6695f1f01907e3966fab579a7afb2ebc0ef40e66393085a83f359990e34fbb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.233/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1bc83beb3af12804da77fa5b55e64f2c043f750e4e8136bcf1f4ca0ce420902b"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.233/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1dd84687911ec16cd53eeb3465dda8c808d912d1ad5fad1a0f5801e16c37b621"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
