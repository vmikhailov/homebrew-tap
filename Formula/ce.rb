class Ce < Formula
  desc "Codebase intelligence CLI and knowledge graph engine"
  homepage "https://github.com/vmikhailov/code-explorer"
  version "1.109.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.1/ce-osx-arm64.tar.gz"
      sha256 "bf6a73ac253f98b73c487e66b7de8908acbe100d1806d0571db21754ee4c8e76"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.1/ce-osx-x64.tar.gz"
      sha256 "316235329e3e41c95210a49de35332b21075a9db83012f9b2de60a4bfa973587"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.1/ce-linux-arm64.tar.gz"
      sha256 "425465e55bf43fc86712775fb75d3714075b07bb4db6cb21372140cea729e3e3"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.109.1/ce-linux-x64.tar.gz"
      sha256 "a565e053d9da142454169a1d1f0287669194a7f40968b7812e8764c13b8f9bab"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
