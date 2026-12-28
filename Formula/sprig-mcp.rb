class SprigMcp < Formula
  desc "MCP server that lets AI agents inspect a running Spring Boot application"
  homepage "https://github.com/nyszyedel/sprig-mcp"
  version "0.7.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nyszyedel/sprig-mcp/releases/download/v0.7.0/sprig-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "50cb0a6ce8c2243811efa94dbd3e8de8a251cd6022587a634828e0c2ce2c7fd0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nyszyedel/sprig-mcp/releases/download/v0.7.0/sprig-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "54f4181d4bcee644c2b7fd2cd25e78c4b13b805552688f521bbe57e814048199"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nyszyedel/sprig-mcp/releases/download/v0.7.0/sprig-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0f085d489f38a80d82f919362ef394bed6249c6831c37536b95f5e8cbe12509f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nyszyedel/sprig-mcp/releases/download/v0.7.0/sprig-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "943bcbf695fbb23cbea6bc7a298c3802d1ddc51338394822180a6996a690f7b8"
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
