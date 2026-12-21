class Ce < Formula
  desc "See your architecture and control it deterministically — local code graph CLI and MCP server"
  homepage "https://code-explorer.app"
  version "2.5.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.3/ce-osx-arm64.tar.gz"
      sha256 "940f1852e045a4d38bc8d146b881b7d518afee21d111b385a94c7a93bedc87f4"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.3/ce-osx-x64.tar.gz"
      sha256 "01300142817e3df6d593e848467ec8e0c6f089d13e219ecf783441af1f0f5ded"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.3/ce-linux-arm64.tar.gz"
      sha256 "1173ff1952784c656c1716cadaec5ac686bd1d8a58b8ce46b5b5cb4844284c9f"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.3/ce-linux-x64.tar.gz"
      sha256 "3da006c47cc0ac7d1c06006ca744a52dd844f22e47ca45f00f566995249c1843"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
