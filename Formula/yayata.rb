class Yayata < Formula
  desc "A mouse-first todo app for the terminal"
  homepage "https://github.com/Said-MZ/yayata#readme"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Said-MZ/yayata/releases/download/v0.5.0/yayata-aarch64-apple-darwin.tar.xz"
      sha256 "5f8344a3cce5b95093174776c2dcadcd018cb25a22b52dfa62fc2e098bc9fa72"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Said-MZ/yayata/releases/download/v0.5.0/yayata-x86_64-apple-darwin.tar.xz"
      sha256 "ad42b1ba53fc949f298c0e1876e9667ef424cea67259cc12f2ca4714e49b39ec"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Said-MZ/yayata/releases/download/v0.5.0/yayata-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "02abc8615e2258d3601be5e431cb8538eef0fcd6553b29d4199f44d9f23ee22c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Said-MZ/yayata/releases/download/v0.5.0/yayata-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4ca95842324c8703a7c5a1dc618870e993faf89c2b5b415ebe46741d4b7998e9"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "yayata"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "yayata"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "yayata"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "yayata"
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
