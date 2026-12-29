class Clit < Formula
  desc "Agent-first Telegram CLI for terminals and coding agents"
  homepage "https://github.com/zeromask-labs/clit"
  version "2.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/zeromask-labs/clit/releases/download/v2.1.0/clit_v2.1.0_darwin_arm64.tar.gz"
      sha256 "81057e3cd2cab9a889e8829453fddf80d04281fc64c8d5c23b30a37f5ab3cd17"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeromask-labs/clit/releases/download/v2.1.0/clit_v2.1.0_linux_arm64.tar.gz"
      sha256 "8aaa05bf1edcc7788cd56ff25a9a5434f1550c478d7d32b38407b7660e5fafff"
    end

    on_intel do
      url "https://github.com/zeromask-labs/clit/releases/download/v2.1.0/clit_v2.1.0_linux_amd64.tar.gz"
      sha256 "90a9550519f6669f9c7b9fb238a16cc7840c7f12db27fd5b3080ad9f86ee7f6b"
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
