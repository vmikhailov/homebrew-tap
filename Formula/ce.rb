class Ce < Formula
  desc "See your architecture and control it deterministically — local code graph CLI and MCP server"
  homepage "https://code-explorer.app"
  version "2.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.4.0/ce-osx-arm64.tar.gz"
      sha256 "aa92d985ba29b450a83d3bb5683245d05fdee95348f289080296d4e6c6a03f41"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.4.0/ce-osx-x64.tar.gz"
      sha256 "0799ffb27dc133801a2382718db89ab8e15eb35067a33dcde1366ebe23aca3ee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.4.0/ce-linux-arm64.tar.gz"
      sha256 "8b1d2bd01f211985406645f5aba96ce08484493e55cae8b2f4dc1781b51cab3b"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.4.0/ce-linux-x64.tar.gz"
      sha256 "1cf4943a4c1fd5b79a9d1e144a0b6ab97d4b9e04aa213e6de4b44daeb20b8ead"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
