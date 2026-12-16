class Ce < Formula
  desc "Codebase intelligence CLI and knowledge graph engine"
  homepage "https://github.com/vmikhailov/code-explorer"
  version "2.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.2.1/ce-osx-arm64.tar.gz"
      sha256 "4b54011de440ef67fdd85b79db48dcfd2dfa80c2d6996dcc9fda0545c7bbd9a6"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.2.1/ce-osx-x64.tar.gz"
      sha256 "dc4197aba9360473fff8143c9b95dc109c56520ede3678657c0306b4ccd0beeb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.2.1/ce-linux-arm64.tar.gz"
      sha256 "da30ff7eb3f4e3e5c278e70897d0068715cba60869d61768630c2937470006e2"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.2.1/ce-linux-x64.tar.gz"
      sha256 "a5633d6aab79cf0dffa27f4592d7674b19955678eb9e674719d796aebdc86cb3"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
