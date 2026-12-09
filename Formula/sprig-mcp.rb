class SprigMcp < Formula
  desc "MCP server that lets AI agents inspect a running Spring Boot application"
  homepage "https://github.com/nyszyedel/sprig-mcp"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nyszyedel/sprig-mcp/releases/download/v0.3.0/sprig-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "efe4b0e835e5001c5e558e83677d9627d414a4e4a02e747a91ff05bd079cb058"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nyszyedel/sprig-mcp/releases/download/v0.3.0/sprig-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "49d632eda47547ea7805778a3fd53d9288fbfd95c1f12701234c942782eca796"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nyszyedel/sprig-mcp/releases/download/v0.3.0/sprig-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6f002279bea51d2e191a39e5b2ac56d495f0f45f8632ca7120fe6a4a905068a5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nyszyedel/sprig-mcp/releases/download/v0.3.0/sprig-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8effd314a306ffa8c5919b169ceebd008a36613d64454c738766e1079b1e8aa0"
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
