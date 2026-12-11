class Yayata < Formula
  desc "A mouse-first todo app for the terminal"
  homepage "https://github.com/Said-MZ/yayata#readme"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Said-MZ/yayata/releases/download/v0.1.0/yayata-aarch64-apple-darwin.tar.xz"
      sha256 "2b4e28a4ec884d349f386d6079bf263693fa70db9e18f80a5d7b04939fb3b5ca"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Said-MZ/yayata/releases/download/v0.1.0/yayata-x86_64-apple-darwin.tar.xz"
      sha256 "81ea84fb33aaddefc55f767a5dfafb94fe9ef195ca8f43dc368022ef79bd0bf2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Said-MZ/yayata/releases/download/v0.1.0/yayata-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "01c72286893f759bea4b5e76f902aa52b75ecdb07e59efc4b98ea905baff89ff"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Said-MZ/yayata/releases/download/v0.1.0/yayata-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2badc608478a3a98f45076c815eeb2bdfb5f31bec524e376f7f894700677d388"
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
