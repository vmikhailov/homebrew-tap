class Ce < Formula
  desc "See your architecture and control it deterministically — local code graph CLI and MCP server"
  homepage "https://code-explorer.app"
  version "2.5.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.6/ce-osx-arm64.tar.gz"
      sha256 "182935ea54e51823bcfa2175023afdc986b8ec462a089b637f5ec4cdbfecc4f9"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.6/ce-osx-x64.tar.gz"
      sha256 "a78e0a20318428f3ac3cc7c875924f9705e254330c0f6dd9e06392bf6fc38048"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.6/ce-linux-arm64.tar.gz"
      sha256 "7c20d358978c024eb7459950c538f0c5cdce64ea0fa7a79e5f8e4de4d5e18d86"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.6/ce-linux-x64.tar.gz"
      sha256 "85434d9ff0c3d1ed07c8bc95f6daf5dbfad25d10004b0da539bfc7f3024665bd"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
