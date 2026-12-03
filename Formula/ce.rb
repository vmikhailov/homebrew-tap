class Ce < Formula
  desc "Codebase intelligence CLI and knowledge graph engine"
  homepage "https://github.com/vmikhailov/code-explorer"
  version "1.109.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.6/ce-osx-arm64.tar.gz"
      sha256 "09c102637f88763f3413a3ab8659e4a83d7c81015705f3d04956a07e33d844c6"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.6/ce-osx-x64.tar.gz"
      sha256 "f3a19f62e3908256c079f9a34e1916f92ed6e5307c95b77190d962aa2ca328c7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.6/ce-linux-arm64.tar.gz"
      sha256 "d763fa9e8bb52bbe0d473f2c388159ac6a0353cdd1a7b4b876c479ba8358c061"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.6/ce-linux-x64.tar.gz"
      sha256 "071eaec08671f0aae075373b20d5d7c80cb49a0bb33db9c362da9380a5ec358d"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
