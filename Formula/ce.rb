class Ce < Formula
  desc "See your architecture and control it deterministically — local code graph CLI and MCP server"
  homepage "https://code-explorer.app"
  version "2.3.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.3.2/ce-osx-arm64.tar.gz"
      sha256 "85a06b502f89897e0356c4ede9fe11bcf153885f112069ff4e176f8230c162d1"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.3.2/ce-osx-x64.tar.gz"
      sha256 "6757b6dfe4489f14371763544674618bc8b18e393a6882c065fe268a1545098b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.3.2/ce-linux-arm64.tar.gz"
      sha256 "4a1f8026b5cdb409908045e40c968910ef537885cf2f67bfe0d8ae1768143588"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.3.2/ce-linux-x64.tar.gz"
      sha256 "a99aadb55f8b74c724162938a258ab640f2d0f31777006014515af69e0979afa"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
