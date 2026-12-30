class Ksp < Formula
  desc "Local vault for agent secrets"
  homepage "https://bruj0.net/keyspout/"
  version "2.0.0-beta.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bruj0/keyspout/releases/download/v2.0.0-beta.1/ksp-aarch64-apple-darwin.tar.xz"
      sha256 "eaf6c2da17bcc27cee5d8d7d2d0ce23b99251611fde6677c5ef078db28f7bfdd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bruj0/keyspout/releases/download/v2.0.0-beta.1/ksp-x86_64-apple-darwin.tar.xz"
      sha256 "44e2bb5d162fdbdee76adbeba8aa2b78a764ded8f02e1d611eb9308b49b65d2a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bruj0/keyspout/releases/download/v2.0.0-beta.1/ksp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "55f86063e88fb05de214b4d8e465c5a8d00077c95193f42a7c72cc598251dc50"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bruj0/keyspout/releases/download/v2.0.0-beta.1/ksp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4f2e8438d687f5b55ed96b11f96191b4d7c887c87e3af2def79f0be38da3e5aa"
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
