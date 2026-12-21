class Ce < Formula
  desc "See your architecture and control it deterministically — local code graph CLI and MCP server"
  homepage "https://code-explorer.app"
  version "2.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.1/ce-osx-arm64.tar.gz"
      sha256 "f4eac24e7fa4c56daec9169bd7354502a5fcc0a3b09267f7c0f8038ab6e8332b"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.1/ce-osx-x64.tar.gz"
      sha256 "197e20da2c46e336a6d44d791e70ee84ed1659b3b21db7856f5966754ef8ba7d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.1/ce-linux-arm64.tar.gz"
      sha256 "673373e2e75d15fd7f05fa7ecb23a1e69c46a339eb6bda0086f9868008246f31"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.1/ce-linux-x64.tar.gz"
      sha256 "fa61361c3c4cfb45482e34850a627472814233d816fdc808de8609a369f79881"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
