class SprigMcp < Formula
  desc "MCP server that lets AI agents inspect a running Spring Boot application"
  homepage "https://github.com/nyszyedel/sprig-mcp"
  version "0.8.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nyszyedel/sprig-mcp/releases/download/v0.8.0/sprig-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "bd3d1501b421990ab7deed635b038bd2ce2df73a2a35668d663bc3ae30b10c1c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nyszyedel/sprig-mcp/releases/download/v0.8.0/sprig-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "cc059f4fd945df0eae782a22cca1a979260ce3787b2c89bcff1675389995ddad"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nyszyedel/sprig-mcp/releases/download/v0.8.0/sprig-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5ac0ab9a9baa557f50670d5e7defa4e1a7ea56a6a23d2e81ddc4edbfde9f152a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nyszyedel/sprig-mcp/releases/download/v0.8.0/sprig-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "91edbac38a13a919fdeccd4f4e9d553d2385074f4b65243f5c749bb675318be7"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "sprig-mcp"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "sprig-mcp"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "sprig-mcp"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "sprig-mcp"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
