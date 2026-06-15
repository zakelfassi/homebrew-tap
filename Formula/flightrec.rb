class Flightrec < Formula
  desc "Git-like filesystem observability for AI agents"
  homepage "https://zakelfassi.github.io/flightrec"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/zakelfassi/flightrec/releases/download/v0.2.0/flightrec-aarch64-apple-darwin.tar.xz"
      sha256 "8795ff3af43a9d9eb925161a7cb7b98b801adc1e13075febbcee6955c6e941eb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zakelfassi/flightrec/releases/download/v0.2.0/flightrec-x86_64-apple-darwin.tar.xz"
      sha256 "b95bc3ee295a74ff54fdc8822485a6fa6aa272723f48be247ac9e64968cb053b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/zakelfassi/flightrec/releases/download/v0.2.0/flightrec-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "34eaab4323794ba6988ba4e3a3b325b183cc8bcddc1f16ac7454abe569e40621"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zakelfassi/flightrec/releases/download/v0.2.0/flightrec-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9779ea2e1d3077d8e6bb24d8b9113130386a831f7642e716217f108cd68f2acd"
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
