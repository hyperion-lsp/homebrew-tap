class HyperionLsp < Formula
  desc "Java and Kotlin language server with Gradle and Maven project support"
  homepage "https://github.com/hyperion-lsp/hyperion-lsp"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.7.0/hyperion-lsp-aarch64-apple-darwin.tar.xz"
      sha256 "9b09538cbd5573538006489a3fff1def883e12c440fc49eac662889ad8191a78"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.7.0/hyperion-lsp-x86_64-apple-darwin.tar.xz"
      sha256 "9cc77dbd1c2a9555166c1b04e126522112d5bac1e64034bd68226704335326cd"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.7.0/hyperion-lsp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "dcf0886a5d3fa6205a1f28840796a24adbbd096439e42e5d0674ef8c5bd8358c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.7.0/hyperion-lsp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6d4110496b6e7c6ccdb1cad17d130960214a835550c76c14dcd767d70756b228"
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
