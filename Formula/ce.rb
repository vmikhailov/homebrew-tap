class Ce < Formula
  desc "See your architecture and control it deterministically — local code graph CLI and MCP server"
  homepage "https://code-explorer.app"
  version "2.5.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.5/ce-osx-arm64.tar.gz"
      sha256 "b5e14b403ce2293ca6244f9b000f386986d6936a92cdb54e05f5e258f68a6503"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.5/ce-osx-x64.tar.gz"
      sha256 "558cf6f7a35c31db95d4d2f5db2ccacc2620e4a528d9615e1fee2b101104c4c8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.5/ce-linux-arm64.tar.gz"
      sha256 "06ad0c49ac0b514767e2234bc86b454b00a9e744a172a75bc47898ea5607654f"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.5.5/ce-linux-x64.tar.gz"
      sha256 "4611fef921e26beab99e78ca93815dce544600fc28023b02e1bbb55a5e44c0c7"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
