class SprigMcp < Formula
  desc "MCP server that lets AI agents inspect a running Spring Boot application"
  homepage "https://github.com/nyszyedel/sprig-mcp"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nyszyedel/sprig-mcp/releases/download/v0.5.0/sprig-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "a31315e07fc38659f0924fcc4fb09ea87b78941c611a9089de0fb66a245fc620"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nyszyedel/sprig-mcp/releases/download/v0.5.0/sprig-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "85dc090e3096a5b4081fbdcbf8d61e526d215575605c3755d1d61c5af38d6309"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nyszyedel/sprig-mcp/releases/download/v0.5.0/sprig-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c087aee219f0210dd0312001be2f22df842b7475cb335edb377c667d29e0c011"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nyszyedel/sprig-mcp/releases/download/v0.5.0/sprig-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1eb7bc9b71722ec10aef5147497af81332ec000066d92d7d6ae0d832daf875a1"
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
