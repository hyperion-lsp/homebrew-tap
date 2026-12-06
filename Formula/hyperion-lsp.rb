class HyperionLsp < Formula
  desc "Java and Kotlin language server with Gradle and Maven project support"
  homepage "https://github.com/hyperion-lsp/hyperion-lsp"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.3.0/hyperion-lsp-aarch64-apple-darwin.tar.xz"
      sha256 "26e80dd6d4be3477792e7243abcba4d544c591f6d82a7788907f395aad926829"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.3.0/hyperion-lsp-x86_64-apple-darwin.tar.xz"
      sha256 "89b274360f4a2d6a79ee2e354aa1e44f642553ce96322c5470e6c1903be45fb7"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.3.0/hyperion-lsp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e19ff68ab5bc1b8735cec749b6b3177d672a9360df404fa6ab7283daaf3afdb6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.3.0/hyperion-lsp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8076743aae2c8f9b252f7cb4620947530d6c62e33710d2a370c4c219f116d026"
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
