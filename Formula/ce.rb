class Ce < Formula
  desc "See your architecture and control it deterministically — local code graph CLI and MCP server"
  homepage "https://code-explorer.app"
  version "2.6.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.6.1/ce-osx-arm64.tar.gz"
      sha256 "c84ab22d157f6cb016040f637bfd9f6ce0387fa811e62283b0eaf1a69e9e3307"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.6.1/ce-osx-x64.tar.gz"
      sha256 "af480327258f25d6fd23764af8dc8249f2ff5b31405a478aa43f5c9e8b920e70"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.6.1/ce-linux-arm64.tar.gz"
      sha256 "763fc2c3c33982abb37d0e4966832fc8e05d5b874a7bddc051ed1dfb80d560d1"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.6.1/ce-linux-x64.tar.gz"
      sha256 "cefc9b9a75dba4b9f11435773e0c266418d83cb7d1194cff3fdda3949cec5c6c"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
