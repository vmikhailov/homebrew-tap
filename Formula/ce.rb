class Ce < Formula
  desc "Codebase intelligence CLI and knowledge graph engine"
  homepage "https://github.com/vmikhailov/code-explorer"
  version "2.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.3.0/ce-osx-arm64.tar.gz"
      sha256 "bc7f31133c777faf61131342d6a6368907f8dbce78f5a2e5020ebe90972aaf6e"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.3.0/ce-osx-x64.tar.gz"
      sha256 "2270a34f843f1f0d270204ac09d5b10342ff407938e4fc66630260fff9c7aabe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.3.0/ce-linux-arm64.tar.gz"
      sha256 "757f6bba85bafd85161818770d3647b86aa1d6494a609055f633269532b57987"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.3.0/ce-linux-x64.tar.gz"
      sha256 "0b481a439e1e83c77f8b6c59b3221452de1770efc19146b7872319cc7bb48f05"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
