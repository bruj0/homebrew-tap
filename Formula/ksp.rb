class Ksp < Formula
  desc "A serverless, contract-based secret manager for agents"
  homepage "https://github.com/bruj0/keyspout"
  version "1.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bruj0/keyspout/releases/download/v1.3.1/ksp-aarch64-apple-darwin.tar.xz"
      sha256 "9a259a2abeeb145fda6154e2a5363750304e08bf8908ee50b2f447bfbe625dd8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bruj0/keyspout/releases/download/v1.3.1/ksp-x86_64-apple-darwin.tar.xz"
      sha256 "dbf0c71abaa28369ed2406856895f09dc79eb9b3343ea66bf44a1e3f37b05edc"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bruj0/keyspout/releases/download/v1.3.1/ksp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "cbd0eba08939ff79b27c8d072da25e52ce51aa2ba9fc22e39dce83482b9d5b51"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bruj0/keyspout/releases/download/v1.3.1/ksp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "63a8339eeba6578c33db83fbc618cd62ac7e1fba972382446842a371a07cf250"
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
