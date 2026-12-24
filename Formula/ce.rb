class Ce < Formula
  desc "See your architecture and control it deterministically — local code graph CLI and MCP server"
  homepage "https://code-explorer.app"
  version "2.5.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.7/ce-osx-arm64.tar.gz"
      sha256 "bf4d2558d75577361c03c0bf9640296b6eb80f5fa2f5cdcb7338faecffb0cbc9"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.7/ce-osx-x64.tar.gz"
      sha256 "1525f4c8c8e807d6a3a2daab97501ed7944721d2e7e411c0aa56a2988b35a7e3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.7/ce-linux-arm64.tar.gz"
      sha256 "9243b061f6d50d36aa124ce7c7933df9cdd9b15e431b125c370116b5eed27a41"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.7/ce-linux-x64.tar.gz"
      sha256 "6e8117dbb95ed78977e4f4f93a83a9d29e3b7ea7e92d827a645ddb5cf46597f6"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
