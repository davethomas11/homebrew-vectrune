class Vectrune < Formula
  desc "VectRune CLI tool"
  homepage "https://github.com/davethomas11/vectrune"
  version "0.3.14"

  on_macos do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.14/vectrune-macos-arm64.tar.gz"
      sha256 "27f2c9aab8e6e32a35f70450c75e4a5862e1ab12d6d2a4cc1ac5d27b7ecc8c17"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.14/vectrune-macos-x86_64.tar.gz"
      sha256 "18b95fd97a47d47257873b9f2e23043356b5ed4e9170ff6a351b03a812c079aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.14/vectrune-linux-arm64.tar.gz"
      sha256 "56ae8cc6d447a79bfc72e2b4c34c2f3227d82c0aaf9736e05cf4ce9609ab9933"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.14/vectrune-linux-x86_64.tar.gz"
      sha256 "9651762e64c44174570ea1418ea067c25a8d63c3b3ad6131c4053fb46b2c0027"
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
