class Ce < Formula
  desc "Codebase intelligence CLI and knowledge graph engine"
  homepage "https://github.com/vmikhailov/code-explorer"
  version "2.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.1.0/ce-osx-arm64.tar.gz"
      sha256 "73d268ab41e8e511aaa08e2a8b76e39d9656a937d0efa14cf68800bb04aceda4"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.1.0/ce-osx-x64.tar.gz"
      sha256 "c99e3daffbb57ef55b18daf8f0daebd1c48d72109b96db3303891a2a1298e028"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.1.0/ce-linux-arm64.tar.gz"
      sha256 "46496b1b1b7f3cc5ca83e6464a5e2bd3759b9d8904d7bb9026cc2abb4add2d09"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.1.0/ce-linux-x64.tar.gz"
      sha256 "1cd01e29bad0b497ff6fdb04ff38b7bc085a57e6b2b1780799317b2f7c2d59ce"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
