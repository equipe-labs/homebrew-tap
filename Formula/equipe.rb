class Equipe < Formula
  desc "Full software squad of AI agents, on your own Claude Code and Codex plans"
  homepage "https://equipe.im"
  version "0.103.226"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.226/equipe-aarch64-apple-darwin.tar.gz"
      sha256 "04988cccb5eca72e4eb97a8e05a597076275e05ce0ae1dd6012839ae6854a355"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.226/equipe-x86_64-apple-darwin.tar.gz"
      sha256 "aa028b0d9fecd8bd0584dbca33acfc81a61aad06362f18911dc4169a4c1deafa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.226/equipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "603c39c80fb411b0cac9fba57af477d479a6ab66438396375c37c1dd477d547f"
    end
    on_intel do
      url "https://github.com/equipe-labs/equipe/releases/download/v0.103.226/equipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fdbe4f3319b3e11be0e49c63ffc59aa37af400b23b8b670dd987b2911cf353c9"
    end
  end

  def install
    bin.install "equipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equipe --version")
  end
end
