class HyperionLsp < Formula
  desc "Java and Kotlin language server with Gradle and Maven project support"
  homepage "https://github.com/hyperion-lsp/hyperion-lsp"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.6.0/hyperion-lsp-aarch64-apple-darwin.tar.xz"
      sha256 "2708a0f311649e38471b8dec7a6cee4edc9a0118d68178da55fe3006de9d713d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.6.0/hyperion-lsp-x86_64-apple-darwin.tar.xz"
      sha256 "873b84589fe62257e522a6cd9ec7e8aed558b99995129b4b8855300e03385d01"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.6.0/hyperion-lsp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5b2b7f06f19de9ab90f94e8208cf01c4030bb96afee57b3da59980dd64cc4c1f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.6.0/hyperion-lsp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f5dcd0f2a736dbd84a40f9d8811e3469283f5febd2ed2efb3ddd74983092c14f"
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
