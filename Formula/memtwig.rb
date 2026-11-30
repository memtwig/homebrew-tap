class Memtwig < Formula
  desc "Git-native Markdown memory layer and MCP server for AI coding agents"
  homepage "https://memtwig.com"
  version "1.7.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/memtwig/memtwig/releases/download/v1.7.1/memtwig_1.7.1_darwin_arm64.tar.gz"
      sha256 "a1e7cd42e68f26bee54a9e1be10b3857f6dcaea22dbe7f2f023023bfc04f038d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/memtwig/memtwig/releases/download/v1.7.1/memtwig_1.7.1_darwin_amd64.tar.gz"
      sha256 "e149ab779a137fdde5fbaed7e36e56e011eb6bd9df1bd1a6297aac582baaf3a4"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/memtwig/memtwig/releases/download/v1.7.1/memtwig_1.7.1_linux_arm64.tar.gz"
      sha256 "5fd8b06de929a550c04d67c85495f5e5ecdab908c05e4a9a60353cbcc2e982df"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/memtwig/memtwig/releases/download/v1.7.1/memtwig_1.7.1_linux_amd64.tar.gz"
      sha256 "41fe6cb1d9abc7ada166622f3653aa8fa37bde8d03cd605778404af56ef14c70"
    end
  end

  def install
    bin.install "memtwig"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/memtwig --version")
  end
end
