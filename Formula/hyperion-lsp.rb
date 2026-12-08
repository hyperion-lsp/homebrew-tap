class HyperionLsp < Formula
  desc "Java and Kotlin language server with Gradle and Maven project support"
  homepage "https://github.com/hyperion-lsp/hyperion-lsp"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.8.4/hyperion-lsp-aarch64-apple-darwin.tar.xz"
      sha256 "d1bed8c717b0023f29a20a23235c76fb998ec078e0b4a5d2ca867237d3209fb3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.8.4/hyperion-lsp-x86_64-apple-darwin.tar.xz"
      sha256 "100c3b0977e2db4c01e4c4b25c9940ba16ad85b22e20bc90069078aa5e35a416"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.8.4/hyperion-lsp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "366c67aecf4a8e29b67ce111a74002f3c04546254762a625690a8ea2e33b1523"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hyperion-lsp/hyperion-lsp/releases/download/v0.8.4/hyperion-lsp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7607e0c805529f91c7e0373b167a9bf58bd61e583f73c0bf88ee4eab7edbc9e4"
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
