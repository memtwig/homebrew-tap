class Memtwig < Formula
  desc "Git-native Markdown memory layer and MCP server for AI coding agents"
  homepage "https://memtwig.com"
  version "2.0.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/memtwig/memtwig/releases/download/v2.0.1/memtwig_2.0.1_darwin_arm64.tar.gz"
      sha256 "396bb7be0c7773782a14ab0a53a4496da03580a4d939e72bf43506e2a259b72c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/memtwig/memtwig/releases/download/v2.0.1/memtwig_2.0.1_darwin_amd64.tar.gz"
      sha256 "83253000a2325da95227049cb8621c1558d76366bb6bc3e40bcc771bce60186c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/memtwig/memtwig/releases/download/v2.0.1/memtwig_2.0.1_linux_arm64.tar.gz"
      sha256 "55394a43505cf1ae3e358d853ad55c6d4e567e900458d56fa2cea56918c4268f"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/memtwig/memtwig/releases/download/v2.0.1/memtwig_2.0.1_linux_amd64.tar.gz"
      sha256 "aaefa75b30eb021abe9eaaee7fe834c2ac761e7fa9eb6a482ace3286a788a8a5"
    end
  end

  def install
    bin.install "memtwig"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/memtwig --version")
  end
end
