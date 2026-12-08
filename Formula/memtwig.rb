class Memtwig < Formula
  desc "Git-native Markdown memory layer and MCP server for AI coding agents"
  homepage "https://memtwig.com"
  version "2.0.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/memtwig/memtwig/releases/download/v2.0.0/memtwig_2.0.0_darwin_arm64.tar.gz"
      sha256 "63b4fa74e73e00339e985f8787c1d305ccb63fa10d56c8749c8e2397ebc240e7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/memtwig/memtwig/releases/download/v2.0.0/memtwig_2.0.0_darwin_amd64.tar.gz"
      sha256 "5d88b26b1a2723b8e7cf79a3eb835cae9dccb393570dd7cd7c2ba38b4f96e3e7"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/memtwig/memtwig/releases/download/v2.0.0/memtwig_2.0.0_linux_arm64.tar.gz"
      sha256 "97af61bcc0e42293f51258ddfa0cb7b5f2c53fd6cf319b4a41c72722b35ffe79"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/memtwig/memtwig/releases/download/v2.0.0/memtwig_2.0.0_linux_amd64.tar.gz"
      sha256 "a21b6f695c953f90dfa86eacd075a6cecc0b49c9094f451528dbf07311a00af2"
    end
  end

  def install
    bin.install "memtwig"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/memtwig --version")
  end
end
