class Flightrec < Formula
  desc "Git-like filesystem observability for AI agents"
  homepage "https://zakelfassi.github.io/flightrec"
  version "0.2.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/zakelfassi/flightrec/releases/download/v0.2.1/flightrec-aarch64-apple-darwin.tar.xz"
      sha256 "7763f4263a2a4cfa838b0caad60b5eb001633552f625cdbd2766d3be1d38fd03"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zakelfassi/flightrec/releases/download/v0.2.1/flightrec-x86_64-apple-darwin.tar.xz"
      sha256 "9085383d8f6f0af6668ccfeb208128889c3b80097428f2cfe445318c3062f7d9"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/zakelfassi/flightrec/releases/download/v0.2.1/flightrec-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "18dd9d9b55a21f6c9559f3a77892300ca35e55b9487762af4e29f5b23a64dd8c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zakelfassi/flightrec/releases/download/v0.2.1/flightrec-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "16e827da3b14c5b616f2b811194f832bf807ae5f6574cefface809be23d692c5"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-unknown-linux-gnu": {}
  }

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
      bin.install "flightrec"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "flightrec"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "flightrec"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "flightrec"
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
