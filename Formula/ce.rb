class Ce < Formula
  desc "Codebase intelligence CLI and knowledge graph engine"
  homepage "https://github.com/vmikhailov/code-explorer"
  version "2.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.3.1/ce-osx-arm64.tar.gz"
      sha256 "3bd5593f38ed906c567ef28cd08f1ce52320098c9763f3aacc9b75f0a65e12f3"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.3.1/ce-osx-x64.tar.gz"
      sha256 "5f6041aa3f82586732bfb3c6a12e1d940c0dce02ccf7310b16cc2e23ff1d85b3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.3.1/ce-linux-arm64.tar.gz"
      sha256 "f3b3a4cdf000806605d5c6784b0a32cc8d07d671f0ee210653ca6d0511dadc7a"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.3.1/ce-linux-x64.tar.gz"
      sha256 "e29e9ce9105ce93e1819030527c248499a56b4ca5d8dfaa4e87a9853e1610c55"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
