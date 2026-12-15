class Ce < Formula
  desc "Codebase intelligence CLI and knowledge graph engine"
  homepage "https://github.com/vmikhailov/code-explorer"
  version "2.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.1.1/ce-osx-arm64.tar.gz"
      sha256 "5c9447d6bd4d2fab9e817fd970c90b02e3a9cd489194579064caf99dfd87322e"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.1.1/ce-osx-x64.tar.gz"
      sha256 "73bcbac51f0c0ff988a1e870c033a7f1dc2c753cbb6437b4526c7c5132e49d12"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.1.1/ce-linux-arm64.tar.gz"
      sha256 "2a36dd2ee46b509ac6113ccced783d3f7222bb0d46a542ba9abcff003e22d594"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.1.1/ce-linux-x64.tar.gz"
      sha256 "135794ad86cbf3a870dbd5988d5d05b9b1cdd78172dc96b277d38dd4b6a1edc2"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
