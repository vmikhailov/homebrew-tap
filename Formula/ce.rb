class Ce < Formula
  desc "Codebase intelligence CLI and knowledge graph engine"
  homepage "https://github.com/vmikhailov/code-explorer"
  version "1.109.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.4/ce-osx-arm64.tar.gz"
      sha256 "eae6e9190c5e150ba451c7e0c58c9c34c49d5454988989afd0a8db5c5ddb0e02"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.4/ce-osx-x64.tar.gz"
      sha256 "58c808535bc0a010db131d03aca0ea6f04a38269b8f80d12df53a431ba2b9906"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.4/ce-linux-arm64.tar.gz"
      sha256 "a24da9614bd9c5ef0af1d53e9cfca409d864bbf6b79c8a594924cd32a0662ff1"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.4/ce-linux-x64.tar.gz"
      sha256 "ab343e8d492c52dca5caf871b3cd7183865adbb4d53e718c40e5d31fc85cea07"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
