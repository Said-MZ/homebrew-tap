class Yayata < Formula
  desc "A mouse-first todo app for the terminal"
  homepage "https://github.com/Said-MZ/yayata#readme"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Said-MZ/yayata/releases/download/v0.3.0/yayata-aarch64-apple-darwin.tar.xz"
      sha256 "06e9563ad7128b9cc41bdda1a71509158b2cd9102c431feb1f87f258b17d9d31"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Said-MZ/yayata/releases/download/v0.3.0/yayata-x86_64-apple-darwin.tar.xz"
      sha256 "02ad62915e6b8a2c87f453a143b432671d569b2bde8a6b5b4ed34b2dd95afbaf"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Said-MZ/yayata/releases/download/v0.3.0/yayata-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ccf259230e3833f0d25c80221c3ec8781ab43b67519f7ea93894addba7e381fa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Said-MZ/yayata/releases/download/v0.3.0/yayata-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9ce84b3b7a0413978bf9e08d3bbf6a6afde8bdfd602bbea13d048cdb10e16a8b"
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
