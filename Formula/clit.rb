class Clit < Formula
  desc "Agent-first Telegram CLI for terminals and coding agents"
  homepage "https://github.com/zeromask-labs/clit"
  version "2.1.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/zeromask-labs/clit/releases/download/v2.1.1/clit_v2.1.1_darwin_arm64.tar.gz"
      sha256 "6c46fd27606ae9f031948a58faccd75c13fe681861fafdb98fc66378335845a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeromask-labs/clit/releases/download/v2.1.1/clit_v2.1.1_linux_arm64.tar.gz"
      sha256 "83361295bd84d7a27e280a66222e07babb3bc623d55f8f5915f020c662ad9ba2"
    end

    on_intel do
      url "https://github.com/zeromask-labs/clit/releases/download/v2.1.1/clit_v2.1.1_linux_amd64.tar.gz"
      sha256 "f07dfd4a800235d17fa65a2caafda24f981cc4111eb7c19db4783665633a48b6"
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
