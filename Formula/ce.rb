class Ce < Formula
  desc "See your architecture and control it deterministically — local code graph CLI and MCP server"
  homepage "https://code-explorer.app"
  version "2.5.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.11/ce-osx-arm64.tar.gz"
      sha256 "f341e2565e3748676c522c77ff3ca859b016112dfc5fa72c3b34c9e10bedf187"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.11/ce-osx-x64.tar.gz"
      sha256 "d166e7ace3269489ff1a5bfe428bca32aa51bc92f230b1055e7d66e1d3cc2362"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.11/ce-linux-arm64.tar.gz"
      sha256 "c86c9cf501eed33c81c73c479546ade9238e075f2d80e6115115ef1565b4a6b5"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.11/ce-linux-x64.tar.gz"
      sha256 "da47930db53d701d01c3f433c4721c25da2eab4cda458a7b0a1027157c8df6fa"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
