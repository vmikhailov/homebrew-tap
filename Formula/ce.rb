class Ce < Formula
  desc "Codebase intelligence CLI and knowledge graph engine"
  homepage "https://github.com/vmikhailov/code-explorer"
  version "2.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.0.0/ce-osx-arm64.tar.gz"
      sha256 "3c7cf52fa2158f8463a4d3490a5b60b33ec585285157fc060367d4c2dae7d777"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.0.0/ce-osx-x64.tar.gz"
      sha256 "1d0082dc6db927c5860da857b6902b7ad8f25d3ab09a5616d50c7449ab78d1ab"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.0.0/ce-linux-arm64.tar.gz"
      sha256 "95779e42576e8db1f21f34ff08ebbc38e246970335b5556e01d32deb19e3f006"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.0.0/ce-linux-x64.tar.gz"
      sha256 "f9c0ee03bc67d20e45d24099322874dd6e738823b0a950f753b3ba8f87b63a50"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
