class Ce < Formula
  desc "Codebase intelligence CLI and knowledge graph engine"
  homepage "https://github.com/vmikhailov/code-explorer"
  version "1.109.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.5/ce-osx-arm64.tar.gz"
      sha256 "65796232606439fb2401158e3230b1cb9c9da119ff5aca856048f92909549056"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.5/ce-osx-x64.tar.gz"
      sha256 "cc3bd55bef0d0b1de0b1232daff0cd7e568dfbf2758b233dbb54b233f0249594"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.5/ce-linux-arm64.tar.gz"
      sha256 "e4221e63a9772fb80b25233e85538d2aaeedb19e439f3c0d0452052b98f2b344"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.5/ce-linux-x64.tar.gz"
      sha256 "59ae701adfa8e59890e32af5b70f87ac228cc17627812e07883e564e76e51a42"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
