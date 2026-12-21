class Clit < Formula
  desc "Agent-first Telegram CLI for terminals and coding agents"
  homepage "https://github.com/zeromask1337/clit"
  version "1.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/zeromask1337/clit/releases/download/v1.1.0/clit_v1.1.0_darwin_arm64.tar.gz"
      sha256 "a7e912c6aca98e4c9456e7142558b453468978b2cc512ddd04056e41886e791f"
    end

    on_intel do
      url "https://github.com/zeromask1337/clit/releases/download/v1.1.0/clit_v1.1.0_darwin_amd64.tar.gz"
      sha256 "b125f5917070616fe3763c4358b51ca66fa5f6c02d5958d4ec0bb9cf28d939a1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeromask1337/clit/releases/download/v1.1.0/clit_v1.1.0_linux_arm64.tar.gz"
      sha256 "f00bf4df661d55d9d69f7f43f58790025247a1510f037e52f30c60e9ddfbba01"
    end

    on_intel do
      url "https://github.com/zeromask1337/clit/releases/download/v1.1.0/clit_v1.1.0_linux_amd64.tar.gz"
      sha256 "43f11c9d278ba3d38c9f601af8204a1d2d403177329f2fa90212f9161481b805"
    end
  end

  def install
    bin.install "clit"
    (share/"clit").install "skills", "docs"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/clit --version").strip
    assert_path_exists share/"clit/skills/clit/SKILL.md"
    assert_path_exists share/"clit/skills/clit/agents/openai.yaml"
    assert_path_exists share/"clit/docs/upgrade.md"
  end
end
