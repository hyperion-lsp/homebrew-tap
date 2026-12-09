class HyperionLsp < Formula
  desc "Java and Kotlin language server with Gradle and Maven project support"
  homepage "https://github.com/hyperion-lsp/hyperion-lsp"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.8.5/hyperion-lsp-aarch64-apple-darwin.tar.xz"
      sha256 "5dbef329039fa44936f8f25e38c1d22db7e536698fbfadfadcf285d32c3e131f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.8.5/hyperion-lsp-x86_64-apple-darwin.tar.xz"
      sha256 "c7f58807e5f72c4d542bb9bd604b000b66e50d5860370a95ac2f1427427c8f67"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.8.5/hyperion-lsp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d531d1d34b855d8d505e5b3b70324b63cc30c034568c4f2d9cc9b6254e2548b1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.8.5/hyperion-lsp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1ba0c52544923ac002fc241ff14e51996fa6502ea8f9ba4f3be45cc051ac7852"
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
