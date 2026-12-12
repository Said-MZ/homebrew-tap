class Yayata < Formula
  desc "A mouse-first todo app for the terminal"
  homepage "https://github.com/Said-MZ/yayata#readme"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Said-MZ/yayata/releases/download/v0.4.0/yayata-aarch64-apple-darwin.tar.xz"
      sha256 "69de6e69f1cfd04bbf3d11a9a62b54e1309ea1c01115b7d1a3aa0c4774dba362"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Said-MZ/yayata/releases/download/v0.4.0/yayata-x86_64-apple-darwin.tar.xz"
      sha256 "ca6067c68f7c28a05baca7e6c3049681f773f08cfd3789045288eebf3af0091b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Said-MZ/yayata/releases/download/v0.4.0/yayata-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a29fc1dcb65e765f5fe3487c7431bb053123fa3ea932d3090527190f87fd28d0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Said-MZ/yayata/releases/download/v0.4.0/yayata-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4907a8b3c385e3b1a5839816a7bb5f0ddf123de0326096636d8993704314ef73"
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
