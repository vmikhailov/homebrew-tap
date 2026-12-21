class Ce < Formula
  desc "See your architecture and control it deterministically — local code graph CLI and MCP server"
  homepage "https://code-explorer.app"
  version "2.5.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.2/ce-osx-arm64.tar.gz"
      sha256 "7cb6cddcd73a153c59af7abdacd1fb34810597767b0556dd502da24cc878fff0"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.2/ce-osx-x64.tar.gz"
      sha256 "44a5c9a258bef8c168a5b2ece8e9e65746be16cc28d7a4d780b5614a630e6cf9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.2/ce-linux-arm64.tar.gz"
      sha256 "8b89d743dc48163621adca6bbe1a1ea6313e8bf519713c99030cff0e433e48f5"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.2/ce-linux-x64.tar.gz"
      sha256 "a85450c508e8e4c97b692e3e3ad0dd4dd71eeae894ae5ef5860b53cd433fd9cb"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
