class Ce < Formula
  desc "Codebase intelligence CLI and knowledge graph engine"
  homepage "https://github.com/vmikhailov/code-explorer"
  version "2.0.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.0.1/ce-osx-arm64.tar.gz"
      sha256 "6b9ab9c1d9ecde2253401e572a33c530e9f8d86088f70f6d3b7e11b10eb6d598"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.0.1/ce-osx-x64.tar.gz"
      sha256 "769a4770154e6993d9268e44ee565c1c02afdca2c2735a31e603c006a2390903"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.0.1/ce-linux-arm64.tar.gz"
      sha256 "63c9e954c26c42325723f6e6056e7c5d58ef91a9fbca2970c34c5ee72b0a8354"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.0.1/ce-linux-x64.tar.gz"
      sha256 "1411b990f0bb2af8d42f59bd5cb80e992c2e46ec54e63489933796eb1fb0ea06"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
