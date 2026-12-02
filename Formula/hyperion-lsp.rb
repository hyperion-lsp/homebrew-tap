class HyperionLsp < Formula
  desc "Java and Kotlin language server with Gradle and Maven project support"
  homepage "https://github.com/hyperion-lsp/hyperion-lsp"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.1.4/hyperion-lsp-aarch64-apple-darwin.tar.xz"
      sha256 "b6e528e720b0a4a65d45c9b626e3e10bd52dbd11de1b2acffd10eb147e117a45"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.1.4/hyperion-lsp-x86_64-apple-darwin.tar.xz"
      sha256 "8d9ff9ea3db0427c2c47b49b2fe183205f62cfd99b558729c8113f43ddd8f8c8"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.1.4/hyperion-lsp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0fd9a8b6d121e516caec99be6a7857910975f4d005e4962db93138968858495d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.1.4/hyperion-lsp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d33e7361f035778f2ad126ca5d82381f8ed3a6a38af7c6f11e7d6af7c975e090"
    end
  end
  # PolyForm Shield 1.0.0 is source-available; Homebrew has no SPDX entry for it.
  license :cannot_represent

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
