class HyperionLsp < Formula
  desc "Java and Kotlin language server with Gradle and Maven project support"
  homepage "https://github.com/hyperion-lsp/hyperion-lsp"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.1.5/hyperion-lsp-aarch64-apple-darwin.tar.xz"
      sha256 "cbd378557b34f62e3724cf570aebaba73503c4b35f5658524b8a9547d2d5ce63"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.1.5/hyperion-lsp-x86_64-apple-darwin.tar.xz"
      sha256 "e59ed5394b5c71c0c92ec783a2257eb1686931ddca6a134eaf7d2e0f727ec618"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.1.5/hyperion-lsp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "464967270a050a07beebbb0f205e275c142284d04326b34f7bfb9c0400c6526f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.1.5/hyperion-lsp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "790d77948daba14ec5d52a4f80809cc469a3a048353fddd594edf706833d7c51"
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
