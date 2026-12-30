class Ksp < Formula
  desc "Local vault for agent secrets"
  homepage "https://bruj0.net/keyspout/"
  version "2.0.0-beta.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bruj0/keyspout/releases/download/v2.0.0-beta.2/ksp-aarch64-apple-darwin.tar.xz"
      sha256 "7be958473347a8d6269f67798f4f709e26fb85969d7b14b8e9fdb728f7bdb888"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bruj0/keyspout/releases/download/v2.0.0-beta.2/ksp-x86_64-apple-darwin.tar.xz"
      sha256 "50e4b7b3bbfaf903e6b42103c6eff32c296cf977a96d1676f2392e14ec6cb647"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bruj0/keyspout/releases/download/v2.0.0-beta.2/ksp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "734b9aa8eaacf5f2adc4670fe550f66d7a72cef67ac0f4df0112bb12070b8928"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bruj0/keyspout/releases/download/v2.0.0-beta.2/ksp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ff3b3ff950f28afaba411d5fc025aeaafd331e76b293cf90486700908e4ab8c5"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static": {},
    "x86_64-apple-darwin": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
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
      bin.install "ksp"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "ksp"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "ksp"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "ksp"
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
