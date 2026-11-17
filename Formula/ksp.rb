class Ksp < Formula
  desc "A serverless, contract-based secret manager for agents"
  homepage "https://github.com/bruj0/keyspout"
  version "1.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bruj0/keyspout/releases/download/v1.1.0/ksp-aarch64-apple-darwin.tar.xz"
      sha256 "5418e9ca5db6ca3ccf0fdd3494bd65006bd685421214c6aeaa646ff1d7484b6e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bruj0/keyspout/releases/download/v1.1.0/ksp-x86_64-apple-darwin.tar.xz"
      sha256 "45ef012a0a380fb2db7d8ece94ed85c9d634dacd97ee289d2b0a28a3217467f6"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bruj0/keyspout/releases/download/v1.1.0/ksp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "19499b24300598de4beb2b5b9181798f97cec232ca98f6bd3218c7d37865a264"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bruj0/keyspout/releases/download/v1.1.0/ksp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "bb410dbf19732b3157cbbf482701e8cff167e6f6854443676f239356addc44d0"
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
