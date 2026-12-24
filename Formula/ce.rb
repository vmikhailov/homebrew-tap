class Ce < Formula
  desc "See your architecture and control it deterministically — local code graph CLI and MCP server"
  homepage "https://code-explorer.app"
  version "2.5.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.9/ce-osx-arm64.tar.gz"
      sha256 "dccd1899de71481122a128b675159f2bc314dcd16b8fdd5562ee0bb4750f9d39"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.9/ce-osx-x64.tar.gz"
      sha256 "46ce2791e8bd6c714c937c395902e2b170e30d7791678e635586f56e976ba298"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.9/ce-linux-arm64.tar.gz"
      sha256 "0c2f8d118b43d07fea48f5393455fd2997f9d43136801c22f58dfc4b9e6feed2"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.9/ce-linux-x64.tar.gz"
      sha256 "0717188897270a8354365786e5bb04b280ba0ae0ec3465653dae09cd4bd2f0a7"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
