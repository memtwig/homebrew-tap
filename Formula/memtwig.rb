class Memtwig < Formula
  desc "Git-native Markdown memory layer and MCP server for AI coding agents"
  homepage "https://memtwig.com"
  version "1.7.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/memtwig/memtwig/releases/download/v1.7.0/memtwig_1.7.0_darwin_arm64.tar.gz"
      sha256 "a38c11eacc7f259e916a9a15230082cfc636d511fcf4906b6458ac7d565ca3d7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/memtwig/memtwig/releases/download/v1.7.0/memtwig_1.7.0_darwin_amd64.tar.gz"
      sha256 "8866b7058b15b168d8915d50610d11a2662d5cd84644ae3c1366edc2bd316ed7"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/memtwig/memtwig/releases/download/v1.7.0/memtwig_1.7.0_linux_arm64.tar.gz"
      sha256 "6db78230f158cab664049e209b4238c100ce3d83abdc28104bd8452f4e54fcb7"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/memtwig/memtwig/releases/download/v1.7.0/memtwig_1.7.0_linux_amd64.tar.gz"
      sha256 "f9a2d6eabab39a20fdfae7e1ee9312ec3d0631841fbb311414667a43a3f47877"
    end
  end

  def install
    bin.install "memtwig"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/memtwig --version")
  end
end
