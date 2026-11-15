class Ksp < Formula
  desc "A serverless, contract-based secret manager for agents"
  homepage "https://github.com/bruj0/keyspout"
  version "1.0.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bruj0/keyspout/releases/download/v1.0.2/ksp-aarch64-apple-darwin.tar.xz"
      sha256 "d8987f96ba1959b3b3e6460fa0738f24f9cc3d21d1fd2b27500933c9203e09f0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bruj0/keyspout/releases/download/v1.0.2/ksp-x86_64-apple-darwin.tar.xz"
      sha256 "37576c6e08870d8b66c3eb154cc541ccefa5064e207ef832eee00554fe9faf18"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bruj0/keyspout/releases/download/v1.0.2/ksp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a718e40ec1ec8bff945ab5fa8b11975a19cdc43b47436590ec3c334a8b488908"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bruj0/keyspout/releases/download/v1.0.2/ksp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b10e96b056f1860a6dd07baa782eb945f797c3e2a0058b87c6d0e992ab9cf9a4"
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
