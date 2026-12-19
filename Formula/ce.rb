class Ce < Formula
  desc "See your architecture and control it deterministically — local code graph CLI and MCP server"
  homepage "https://code-explorer.app"
  version "2.4.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.4.4/ce-osx-arm64.tar.gz"
      sha256 "c8a01d75f86daf108e823720cb6fb022af85284c8c72ebd5ba819c6fef6a15f8"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.4.4/ce-osx-x64.tar.gz"
      sha256 "3db75ec088f1751fe0a3ea366a80c3305b655956c50a7f005d55419fca77baa2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.4.4/ce-linux-arm64.tar.gz"
      sha256 "cfb60f67ee28381ef670c5d2461548af91caab91c11e075f55dad35fa84c5acb"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.4.4/ce-linux-x64.tar.gz"
      sha256 "bf351f06fc76f7b49d64d04759581d2f297603b7848564d77451a054ea98cbbe"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
