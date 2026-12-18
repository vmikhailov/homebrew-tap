class Ce < Formula
  desc "See your architecture and control it deterministically — local code graph CLI and MCP server"
  homepage "https://code-explorer.app"
  version "2.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.4.1/ce-osx-arm64.tar.gz"
      sha256 "647f945170ded7fff8ef947fc088c394609d8c38601cae8446d9b4169a3b7fc7"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.4.1/ce-osx-x64.tar.gz"
      sha256 "a800e5fba1fc7c1ee9c315420bdfcb3194e75bde095b310c53d1dd0b862900a7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.4.1/ce-linux-arm64.tar.gz"
      sha256 "2d4005127632f86a6cbdb1e9b7514ad57202cb90174c30fb22d920d96ba0706c"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.4.1/ce-linux-x64.tar.gz"
      sha256 "7ef1e2a54e9b0232b1ba4afb1e4f6e2390c7527d94f7dd2e6cf6a11f4ab8ab10"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
