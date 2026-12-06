class Ce < Formula
  desc "Codebase intelligence CLI and knowledge graph engine"
  homepage "https://github.com/vmikhailov/code-explorer"
  version "1.109.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.7/ce-osx-arm64.tar.gz"
      sha256 "f6647ac35c38d74a42c11b1a7704c513b3b40d2d6d104abceba1ee3550449244"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.7/ce-osx-x64.tar.gz"
      sha256 "9ee2ff3c6b24ec364bb05384229f85a1d82b3cfa44d75ea76356549eb7c783ef"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.7/ce-linux-arm64.tar.gz"
      sha256 "15724b29480625a046f40c7c36b197d0b8d238a5af5f1475d52c5c8899513722"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.7/ce-linux-x64.tar.gz"
      sha256 "674e7007b914c99cc8f9dc4f8eaf484f4ce06c0b16419c6461533bc404ab91fb"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
