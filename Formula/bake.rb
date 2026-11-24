class Bake < Formula
  desc "Task runner built to be tastier than `make`"
  homepage "https://github.com/trinio-labs/bake"
  version "2.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/trinio-labs/bake/releases/download/v2.4.0/bake-cli-aarch64-apple-darwin.tar.gz"
      sha256 "fa5619a90896130d1eb072cb433310de65c39fa1374bcf638292f903d60d39da"
    end
    if Hardware::CPU.intel?
      url "https://github.com/trinio-labs/bake/releases/download/v2.4.0/bake-cli-x86_64-apple-darwin.tar.gz"
      sha256 "5faf6734aecab44175f8832a6f1e0fd838bf243f61898d321bca4d7c23d015f6"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/trinio-labs/bake/releases/download/v2.4.0/bake-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0348fbc2a532a5871757d1a1bdea02e059dd69548ff90e3591a5e4b47e13fcb5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/trinio-labs/bake/releases/download/v2.4.0/bake-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7636ad12f017bfd5569b317cfa9506ae99b39294fbdea3e66ba3468fb3c9d92a"
    end
  end
  license "Apache-2.0"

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
      bin.install "bake"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "bake"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "bake"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "bake"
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
