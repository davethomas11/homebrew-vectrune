class Vectrune < Formula
  desc "VectRune CLI tool"
  homepage "https://github.com/davethomas11/vectrune"
  version "0.3.12"

  on_macos do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.12/vectrune-macos-arm64.tar.gz"
      sha256 "d91380ee8192b11b2a146c15bc7332c73a84133228d08c88a005d0473039542c"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.12/vectrune-macos-x86_64.tar.gz"
      sha256 "04f0ae28b5ad8ea45e2384cc72a4295f782c6726454a37f3c5f891b40194b1a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.12/vectrune-linux-arm64.tar.gz"
      sha256 "e3565a34009c76f13372587ff031185e11933a683da9287fda2b74add549ae77"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.12/vectrune-linux-x86_64.tar.gz"
      sha256 "2612a936e99e886f82446fe0ac813ab2e8c6343b758e17ecd24e1b8d33e39a8f"
    end
  end

  def install
    bin.install "vectrune"
    # Older release archives contain only the binary.
    if (buildpath/"man").directory?
      man1.install "man/man1/vectrune.1"
      man7.install "man/man7/vectrune-language.7"
    end
  end
end
