class PsstCli < Formula
  desc "Turn a natural-language request into one shell command, preloaded at your next prompt"
  homepage "https://github.com/josesolisrosales/psst"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/josesolisrosales/psst/releases/download/v0.1.0/psst-cli-aarch64-apple-darwin.tar.xz"
      sha256 "4a4fca1e5f0903db75e8e8a1358509092fe127306694b8ee390e9b9db7a813e5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/josesolisrosales/psst/releases/download/v0.1.0/psst-cli-x86_64-apple-darwin.tar.xz"
      sha256 "7beeffd95301bed24743089c008ba60b4e5dd7a8ce7fca02ac994647683d0d39"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/josesolisrosales/psst/releases/download/v0.1.0/psst-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2b19cb5dfa8a45d9e19e985e8623891a26f6fb44792a1f0827292fe203b4ab77"
    end
    if Hardware::CPU.intel?
      url "https://github.com/josesolisrosales/psst/releases/download/v0.1.0/psst-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f1dcb3f0c3e6a0e7f80c4c3d7283c9b0a45fa1b4b77bc8d00897ab9a921e87b9"
    end
  end
  license "MIT"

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
      bin.install "psst-bin"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "psst-bin"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "psst-bin"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "psst-bin"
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
