class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.app"
  version "0.103.248"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.248/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "d006f5c89e267b6ed674769b083dc66cc07c5a36c21909d18d147a42c50410b7"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.248/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "a499b299c389fe7ac98f5e2e144fc648e69251de34275bec83621705dcca6001"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.248/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a4197a28cd2e3be9ce1d1649e47c67ed7ff86e0f6678bd4a46880bef860686ba"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.248/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b9d57ba79cb477bb54e072f66cc300aa7efc4ca6bccec3fabca13effbbc9cd8a"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
