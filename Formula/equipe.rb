class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.262"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.262/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "402977b24c40f0ec7ad771796aa97c48c0883da8f45db08486b5457fb6b959f2"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.262/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "3cede0166ef0317b5d75459237a660de79adf32fa69fcc7692fb2102c74561b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.262/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "431df8aae87f6c381dcac5bb6218896e592f084b93ecb8d2ffbadf5f9e54c008"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.262/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8a351e20e088a12cf5cf9f191702b95c2e6ec722b0d881ee6dc665c49022305b"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
