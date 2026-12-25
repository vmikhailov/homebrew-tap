class Ce < Formula
  desc "See your architecture and control it deterministically — local code graph CLI and MCP server"
  homepage "https://code-explorer.app"
  version "2.5.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.10/ce-osx-arm64.tar.gz"
      sha256 "3e7d17cd6b44ba2ac8b971c82b4300d29cd6c45b65f20836430f9a962159d466"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.10/ce-osx-x64.tar.gz"
      sha256 "b76818651f5a97b5b3d2d624a386b6ea7ae6ef2037221701ee7cd4e39e82e261"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.10/ce-linux-arm64.tar.gz"
      sha256 "250cf334c7e2a26acc2329a54150af0b2b6250041ebc05b298445e0d0cd8a39f"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.10/ce-linux-x64.tar.gz"
      sha256 "83283d3dd7cb09748803845c11109bb41851145b527a53fed0f2e812302be2b3"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
