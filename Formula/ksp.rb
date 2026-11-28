class Ksp < Formula
  desc "A serverless, contract-based secret manager for agents"
  homepage "https://github.com/bruj0/keyspout"
  version "1.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bruj0/keyspout/releases/download/v1.3.0/ksp-aarch64-apple-darwin.tar.xz"
      sha256 "328dcf1773149026555de3b23f89425c68b8d271957feda00e8932d2c6d0344b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bruj0/keyspout/releases/download/v1.3.0/ksp-x86_64-apple-darwin.tar.xz"
      sha256 "bde96fa2eb11c4749c235a0565140e8188535ada5a994a6b4b33526107891ffa"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bruj0/keyspout/releases/download/v1.3.0/ksp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c7938bd8e5e72cdd60f4c93558d3f075d6a0bdab533d7d490aa45b5643d826e8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bruj0/keyspout/releases/download/v1.3.0/ksp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f2c4962a5f34c1531fc3c562598edd8e4a4de9402f7f978e0b3f01161e7f8867"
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
      bin.install "ksp", "ksp-op"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "ksp", "ksp-op"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "ksp", "ksp-op"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "ksp", "ksp-op"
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
