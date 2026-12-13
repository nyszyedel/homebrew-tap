class SprigMcp < Formula
  desc "MCP server that lets AI agents inspect a running Spring Boot application"
  homepage "https://github.com/nyszyedel/sprig-mcp"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nyszyedel/sprig-mcp/releases/download/v0.4.0/sprig-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "a3161496dc5a27f25a83ac6e35f2831e50928f46dc6eb762ab91a6e6adfa7237"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nyszyedel/sprig-mcp/releases/download/v0.4.0/sprig-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "22631686113322c95932c658fd9e76fc2829c82445373c1dffb6289ccf50dc8c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nyszyedel/sprig-mcp/releases/download/v0.4.0/sprig-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1db59a993220416e3ae468dc55caba669c6db6ee392e77d975fcc789974b15a4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nyszyedel/sprig-mcp/releases/download/v0.4.0/sprig-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ddd6dc40899dde7a871e3829fdb40339b0c5db76c2a1d7a97c17318950020d7b"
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
