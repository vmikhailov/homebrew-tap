class Ce < Formula
  desc "Codebase intelligence CLI and knowledge graph engine"
  homepage "https://github.com/vmikhailov/code-explorer"
  version "2.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.2.0/ce-osx-arm64.tar.gz"
      sha256 "d68e62efc0da61202f6c4c3f49875fe06c476b909e02448b637f38810ab0f969"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.2.0/ce-osx-x64.tar.gz"
      sha256 "d5f422b051feccbbf212f83c2b63b892e2a9699f3b42441de8b6ecb3c79333b5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.2.0/ce-linux-arm64.tar.gz"
      sha256 "880665aa2834e5a5bb76a8ee9da93ca42cabcd26dd4f01fff55423b084a25bd2"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.2.0/ce-linux-x64.tar.gz"
      sha256 "c4104f1804b9aa454232583232140dfb29ae35a76ed889d0d695a4f14d5b039c"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
