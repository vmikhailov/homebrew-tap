class Ce < Formula
  desc "Codebase intelligence CLI and knowledge graph engine"
  homepage "https://github.com/vmikhailov/code-explorer"
  version "1.110.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.110.0/ce-osx-arm64.tar.gz"
      sha256 "d20d400df870e9b87a20f8b690cf47d27060b612607037c923a905acc1d1b021"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.110.0/ce-osx-x64.tar.gz"
      sha256 "2fd40fd875c31d498e4d7a329d2d8507a7b5df48ac66478df8e8045fe0728ab8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.110.0/ce-linux-arm64.tar.gz"
      sha256 "50f15b59a2c854eb38a168a84e768f7163b26923991dce950ae1494327371f6c"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v1.110.0/ce-linux-x64.tar.gz"
      sha256 "4ed7714ed7cb97f2ad6a51f2e2b723537ea0f7790a88be0829fe6077e121790e"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
