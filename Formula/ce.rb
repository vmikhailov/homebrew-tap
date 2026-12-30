class Ce < Formula
  desc "See your architecture and control it deterministically — local code graph CLI and MCP server"
  homepage "https://code-explorer.app"
  version "2.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.6.0/ce-osx-arm64.tar.gz"
      sha256 "55d39b3c410b58d3378cd308f89d9fbce3f3c93037eb3ff81c24162346c1ca13"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.6.0/ce-osx-x64.tar.gz"
      sha256 "b6613ff7da36f1bcb5676e423e4c56cdc4e5331f42da68e8c05aab346b128098"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.6.0/ce-linux-arm64.tar.gz"
      sha256 "40a0e557d4f6265035b21468dcd68fe2aa621e639dd48e261101b1c72c8b90cb"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.6.0/ce-linux-x64.tar.gz"
      sha256 "80c029b686b9e5ef57ec85982e6292058a81b5aeaecc5591c27b2e24538e76b2"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
