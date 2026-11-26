class Ksp < Formula
  desc "A serverless, contract-based secret manager for agents"
  homepage "https://github.com/bruj0/keyspout"
  version "1.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bruj0/keyspout/releases/download/v1.2.0/ksp-aarch64-apple-darwin.tar.xz"
      sha256 "bc73c57c1439cbb796f12a7ff0acba479ddf04bbca8485de80377bb37f9c3031"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bruj0/keyspout/releases/download/v1.2.0/ksp-x86_64-apple-darwin.tar.xz"
      sha256 "f639f50a724fb6ecc167156777f92092889097fcbd527f9352fa9779028feda6"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bruj0/keyspout/releases/download/v1.2.0/ksp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f4e86caa95e6efde05c39b49cb84e9dcd8ce75a2f0db75e37b706782aea9e789"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bruj0/keyspout/releases/download/v1.2.0/ksp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d9ce4fcbf43cb7d6ecf0d101e7d9e9c723bbde1da2621bc15560631374db8e1d"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
