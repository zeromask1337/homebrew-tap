class Xavier < Formula
  desc "Agent-first CLI for searching X posts via xAI X Search"
  homepage "https://github.com/zeromask1337/xavier"
  version "1.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/zeromask1337/xavier/releases/download/v1.1.0/xavier-1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "7a202bda56f877324bea26b16fefda79b736345adcb6aa8cd54e2601d2f1eca6"
    end

    on_intel do
      url "https://github.com/zeromask1337/xavier/releases/download/v1.1.0/xavier-1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "c7d2d681c93d6bff5e0266f95374e5865993b8a89efb111fcb6780cb278ca613"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeromask1337/xavier/releases/download/v1.1.0/xavier-1.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9841897309013425204a781b8c6ff1939618d9d1fb8467b0fa8f7744d3058c84"
    end

    on_intel do
      url "https://github.com/zeromask1337/xavier/releases/download/v1.1.0/xavier-1.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2fdd088b704000a12e26addaab70621df3da8ca56341668ba9bf2b6a9bb73dce"
    end
  end

  def install
    bin.install "xavier"
  end

  test do
    assert_equal "xavier #{version}", shell_output("#{bin}/xavier --version").strip
  end
end
