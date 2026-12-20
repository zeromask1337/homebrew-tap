class Clit < Formula
  desc "Agent-first Telegram CLI for terminals and coding agents"
  homepage "https://github.com/zeromask1337/clit"
  version "1.0.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/zeromask1337/clit/releases/download/v1.0.1/clit_v1.0.1_darwin_arm64.tar.gz"
      sha256 "215f90ef1a0c978a41f635934cfd142a35fb30de0fd5c5882a1c888913ca6630"
    end

    on_intel do
      url "https://github.com/zeromask1337/clit/releases/download/v1.0.1/clit_v1.0.1_darwin_amd64.tar.gz"
      sha256 "d00e0c6ea95118d6380d5a1f38ffb057ac0467495871af4d64f4fd0aacb007ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeromask1337/clit/releases/download/v1.0.1/clit_v1.0.1_linux_arm64.tar.gz"
      sha256 "0db0fe7c0975dd6aa262bab12ee1c94bd64d1c4515b3942b2340777a75096b28"
    end

    on_intel do
      url "https://github.com/zeromask1337/clit/releases/download/v1.0.1/clit_v1.0.1_linux_amd64.tar.gz"
      sha256 "2f1130c8242e0c44fc1ca8c3bd1f2400376cd906801f5127ebcf97769f1b7f00"
    end
  end

  def install
    bin.install Dir["*/clit"].first
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clit --version")
  end
end
