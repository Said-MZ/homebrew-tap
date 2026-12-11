class Yayata < Formula
  desc "A mouse-first todo app for the terminal"
  homepage "https://github.com/Said-MZ/yayata#readme"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Said-MZ/yayata/releases/download/v0.2.0/yayata-aarch64-apple-darwin.tar.xz"
      sha256 "9fffdffba41e001b29ff7c04b00c64c8bee80370307f01a35127f7718438860a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Said-MZ/yayata/releases/download/v0.2.0/yayata-x86_64-apple-darwin.tar.xz"
      sha256 "9809225e03b9dea25ab16bf1d4ee94c935f65f5445ff59aa7c0d00063772d5d0"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Said-MZ/yayata/releases/download/v0.2.0/yayata-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e7752aa6b4e3dde525faf301ceba430c5fe91a57eb624268a1fdb10443b4f6ae"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Said-MZ/yayata/releases/download/v0.2.0/yayata-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a8ec17da4d6ea5a724a2589c6a6014d0f4e7623bfc421f4af8665463b04e7ed8"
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
