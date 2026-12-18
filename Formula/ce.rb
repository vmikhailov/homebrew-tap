class Ce < Formula
  desc "See your architecture and control it deterministically — local code graph CLI and MCP server"
  homepage "https://code-explorer.app"
  version "2.4.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.4.2/ce-osx-arm64.tar.gz"
      sha256 "6d4b191e827679309b922992b3858c7be62cd6eeb63168d4bb69db53e914914b"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.4.2/ce-osx-x64.tar.gz"
      sha256 "f1b3e6ffbb82be475b7769c215cd449d2c448be45c5e4695424469fc90c12936"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.4.2/ce-linux-arm64.tar.gz"
      sha256 "413b4c59f385bd58c0b7b33f929a87a147db6a94c223e00a1373a73ef247a416"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.4.2/ce-linux-x64.tar.gz"
      sha256 "215fd62a0e74350ce9091819a2549ce9a255dbc767a64a2c6da727939680ab61"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
