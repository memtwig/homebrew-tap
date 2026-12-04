class Memtwig < Formula
  desc "Git-native Markdown memory layer and MCP server for AI coding agents"
  homepage "https://memtwig.com"
  version "1.8.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/memtwig/memtwig/releases/download/v1.8.0/memtwig_1.8.0_darwin_arm64.tar.gz"
      sha256 "ddf63a19d32397fc4fc8ba8c7bbf71a3c934b373125fc8ba9ac63688ce830b48"
    end
    if Hardware::CPU.intel?
      url "https://github.com/memtwig/memtwig/releases/download/v1.8.0/memtwig_1.8.0_darwin_amd64.tar.gz"
      sha256 "40e95ad246e3c118d527be6e3e36ca51eb025294198ef154f62ec16f876ab031"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/memtwig/memtwig/releases/download/v1.8.0/memtwig_1.8.0_linux_arm64.tar.gz"
      sha256 "7d3ced1b63e74a91937d30e4a191069532a031aed2228c6217b9c6a878f3010d"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/memtwig/memtwig/releases/download/v1.8.0/memtwig_1.8.0_linux_amd64.tar.gz"
      sha256 "b018abda2675a8c0fc4aa9b7e7f3e25686a6c9061ffd000a53cab031b410c2c7"
    end
  end

  def install
    bin.install "memtwig"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/memtwig --version")
  end
end
