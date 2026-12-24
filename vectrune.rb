class Vectrune < Formula
  desc "VectRune CLI tool"
  homepage "https://github.com/davethomas11/vectrune"
  version "0.4.2"

  on_macos do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.4.2/vectrune-macos-arm64.tar.gz"
      sha256 "27c05b3df6d38b05428aac70b102b4c0100d4a533b8f3e949748bab68f0c2c86"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.4.2/vectrune-macos-x86_64.tar.gz"
      sha256 "355f4116c69f7dec204a030caf290549cd45c0c39847991b51ddfc251edab3da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.4.2/vectrune-linux-arm64.tar.gz"
      sha256 "c91880b8945f3290fa3605d643225347bec4c8be0691f32443c3ce560cdc5be2"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.4.2/vectrune-linux-x86_64.tar.gz"
      sha256 "f8fc6f761b0484856d352c4755872d7db04387242c2041100e3ddc54c7717a8f"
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
