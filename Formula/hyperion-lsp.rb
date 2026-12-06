class HyperionLsp < Formula
  desc "Java and Kotlin language server with Gradle and Maven project support"
  homepage "https://github.com/hyperion-lsp/hyperion-lsp"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.2.1/hyperion-lsp-aarch64-apple-darwin.tar.xz"
      sha256 "645a5d61112e695b5c07c7c62c2edf83a5dae294f56459be971eafdad9dc004f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.2.1/hyperion-lsp-x86_64-apple-darwin.tar.xz"
      sha256 "6f232c4453c0b3e68e0069dc607b4b90da9bdc223b09b595cf176e012c3b6d09"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.2.1/hyperion-lsp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "50a5357d5984d70e6bfbbfc6aa9a5aec40c1dd1aebbc0b2acce2f7b4b007f4e8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.2.1/hyperion-lsp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e2339d7e35e3cb9e6dc46a7a5ef354e3a51f2bcd66aa6e1b8160efa34f5e1acc"
    end
  end
  license "AGPL-3.0-only"

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "hyperion-lsp"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "hyperion-lsp"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "hyperion-lsp"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "hyperion-lsp"
    end

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hyperion-lsp --version")
  end
end
