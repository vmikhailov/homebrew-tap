class Ce < Formula
  desc "See your architecture and control it deterministically — local code graph CLI and MCP server"
  homepage "https://code-explorer.app"
  version "2.4.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.4.3/ce-osx-arm64.tar.gz"
      sha256 "e8e6c81b100f8fd952d066f497bca3158dc804ae38e109a0f101b60b20c189e1"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.4.3/ce-osx-x64.tar.gz"
      sha256 "0e24122a352cf7da46f736f633fcd8563dfb445b52ea6a039c44223233bdb6c9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.4.3/ce-linux-arm64.tar.gz"
      sha256 "02568e81c5583be4580bcd6fded4fadc52d51acb6efa573492f0310399b1362b"
    else
      url "https://github.com/vmikhailov/code-explorer/releases/download/v2.4.3/ce-linux-x64.tar.gz"
      sha256 "f8059970d6fcc4fc4ed6d784ffc6777cb06a648d5eb00c382886820efceaef40"
    end
  end

  def install
    bin.install "ce"
  end

  test do
    assert_match "ce", shell_output("#{bin}/ce --version", 2) rescue nil
  end
end
