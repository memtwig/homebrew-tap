class Memtwig < Formula
  desc "Git-native Markdown memory layer and MCP server for AI coding agents"
  homepage "https://memtwig.com"
  version "2.0.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/memtwig/memtwig/releases/download/v2.0.2/memtwig_2.0.2_darwin_arm64.tar.gz"
      sha256 "907d8492cbca83a5542f272d5a983a8fc0356f622bc18cc2216980c667bcbc7c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/memtwig/memtwig/releases/download/v2.0.2/memtwig_2.0.2_darwin_amd64.tar.gz"
      sha256 "a5ceb771f9d02b23ba6d3a60ef19027c4ef84968febc3ef673db0b352f9138f6"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/memtwig/memtwig/releases/download/v2.0.2/memtwig_2.0.2_linux_arm64.tar.gz"
      sha256 "8c57737be72562d997391ed860a89c2173aa6237b2f2d1222e2cda15ec103c8e"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/memtwig/memtwig/releases/download/v2.0.2/memtwig_2.0.2_linux_amd64.tar.gz"
      sha256 "d8f2909328118301a80ff7a294808f87bf1fa2a37122dc9044ae4f04bf0cc112"
    end
  end

  def install
    bin.install "memtwig"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/memtwig --version")
  end
end
