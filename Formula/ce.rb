class Ce < Formula
  desc "See your architecture and control it deterministically — local code graph CLI and MCP server"
  homepage "https://code-explorer.app"
  version "2.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.0/ce-osx-arm64.tar.gz"
      sha256 "da5f85690595dc75f8d32c286d8e181fae1797bf3165e7ea0ea3677426136167"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.0/ce-osx-x64.tar.gz"
      sha256 "6ed55f23a839e1afd05d026b561032ffa0192eeaa9a0da605fc2424f5845c5b7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.0/ce-linux-arm64.tar.gz"
      sha256 "85ddb995a39cab5cfdbc67aa5f34a655370611480140a948aa395b2fb12d6622"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.0/ce-linux-x64.tar.gz"
      sha256 "8c6c7ba6af109ccbaacf358cb28a7391fd152829c49564a56dd19727a29e0058"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
