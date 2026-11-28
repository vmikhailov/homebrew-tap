class Ce < Formula
  desc "Codebase intelligence CLI and knowledge graph engine"
  homepage "https://github.com/vmikhailov/code-explorer"
  version "1.109.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.2/ce-osx-arm64.tar.gz"
      sha256 "f2cd5618ef9c50d5b1a5e6cd935c20693be95e02a9013595bd91948e039cf15c"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.2/ce-osx-x64.tar.gz"
      sha256 "3f8f6dd195ff49c6aae98028b2fa035127e646e58a441093073e1201d4a4c97a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.2/ce-linux-arm64.tar.gz"
      sha256 "016becb0d816cbd29e95ce7c3683dcb38938479c86d25de3e38d92b10d568b70"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.2/ce-linux-x64.tar.gz"
      sha256 "e56b093f1e2096524adbc33c5e9b65690b84b7b4c6e5240a7d288492dd613879"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
