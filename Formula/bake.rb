class Bake < Formula
  desc "Task runner built to be tastier than `make`"
  homepage "https://github.com/trinio-labs/bake"
  version "2.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/trinio-labs/bake/releases/download/v2.5.0/bake-cli-aarch64-apple-darwin.tar.gz"
      sha256 "a9d12be94a748633679a6a1f60d9aa6b996d2cf51e93a7e200b0d36391fd94e0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/trinio-labs/bake/releases/download/v2.5.0/bake-cli-x86_64-apple-darwin.tar.gz"
      sha256 "b6702f2f92dbb7e57bd734c2403fac862759a9ee004d810d08309c96dbbcfc00"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/trinio-labs/bake/releases/download/v2.5.0/bake-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9ec4d52e52e4b4038285c51db10dd2e29e28af9c250dababc8dd0c46d3cecff0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/trinio-labs/bake/releases/download/v2.5.0/bake-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "08c8daf1d2ff1dbde845fb6ba71a9c549dbd06095c93f8c9c661d0d99b4cb9cd"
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
