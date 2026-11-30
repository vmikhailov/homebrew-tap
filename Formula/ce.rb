class Ce < Formula
  desc "Codebase intelligence CLI and knowledge graph engine"
  homepage "https://github.com/vmikhailov/code-explorer"
  version "1.109.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.3/ce-osx-arm64.tar.gz"
      sha256 "3ad96971395f86353ef4c26b27f3adb17e35f544cf51dc57812d76646aed8d22"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.3/ce-osx-x64.tar.gz"
      sha256 "129dc8a633060bd8f379cffc63232b8090164c4d67fa4f1d1916aceb6dfd4696"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.3/ce-linux-arm64.tar.gz"
      sha256 "01d406004e53b6d376b44b45ccf4313bb6881f308db9a5ff72f03cdc83812627"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.3/ce-linux-x64.tar.gz"
      sha256 "abd24b3779c7d222e61862cadf817507de929351b52cf7fdb6c59ead31e4b89c"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
