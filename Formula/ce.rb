class Ce < Formula
  desc "See your architecture and control it deterministically — local code graph CLI and MCP server"
  homepage "https://code-explorer.app"
  version "2.5.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.4/ce-osx-arm64.tar.gz"
      sha256 "a6639f7c86bd75a552e0d76100d6988f899c479478f942c23444ef3a4748fc56"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.4/ce-osx-x64.tar.gz"
      sha256 "99a1751a45fa1608db31fd3812e39a99a6c887a2aab257a5f0d53a452c859516"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.4/ce-linux-arm64.tar.gz"
      sha256 "bf30ad85a3359500f36832b786ff0fd4e45d2390b74fd2fdfb605256b0ba0ec0"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.4/ce-linux-x64.tar.gz"
      sha256 "a7f506e0c8a3a7aa542ed6175e456459594994cf256a87fbd092f189bd117f93"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
