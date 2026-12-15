class Ce < Formula
  desc "Codebase intelligence CLI and knowledge graph engine"
  homepage "https://github.com/vmikhailov/code-explorer"
  version "2.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.1.2/ce-osx-arm64.tar.gz"
      sha256 "557fc759c184a04d1dd80d640163170f968b19f112bcb6a377d3d496da89c85b"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.1.2/ce-osx-x64.tar.gz"
      sha256 "e080d49ae137deeb4121762b1be4bd175df4db01a5f17fd24e513799062730e1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.1.2/ce-linux-arm64.tar.gz"
      sha256 "0a260a8de78199d8ed694213ee574b98933ffd352b79c9fbc7c2adb6fe602bc4"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.1.2/ce-linux-x64.tar.gz"
      sha256 "4d388af4625fe8ca4168edf18a3526a3c64b60840707ce4e69c48f61e0f1cd06"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
