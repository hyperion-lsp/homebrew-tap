class HyperionLsp < Formula
  desc "Java and Kotlin language server with Gradle and Maven project support"
  homepage "https://github.com/hyperion-lsp/hyperion-lsp"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.8.2/hyperion-lsp-aarch64-apple-darwin.tar.xz"
      sha256 "0204e5e80d294dc20aad8ef4f359f0e34d72f28e6dbc71cecec5865e60378b0d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.8.2/hyperion-lsp-x86_64-apple-darwin.tar.xz"
      sha256 "8c5145d9a46fd4def6722f23e4471d09200f29d3a8e1522cd1b1c8d9732153df"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.8.2/hyperion-lsp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "aa164fdfe3d3eb47792029f7fb4d5764ab910584778a3ea2b6b21e6afdd8eb52"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.8.2/hyperion-lsp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "145783515ca5b3f3278613e32c00751fe792884456340b7f15ab50ee5a056e8e"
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
