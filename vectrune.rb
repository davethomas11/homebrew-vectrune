class Vectrune < Formula
  desc "VectRune CLI tool"
  homepage "https://github.com/davethomas11/vectrune"
  version "0.4.4"

  on_macos do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.4.4/vectrune-macos-arm64.tar.gz"
      sha256 "038505e3ea3d78187ffb6e85431d38a9987ab7e0125a2025d3d2c9fb87660e0c"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.4.4/vectrune-macos-x86_64.tar.gz"
      sha256 "cdf151f91fe5890c75c6f4d9a23cb90c5743dfdf62a8c1cdec24cea74139fc3c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.4.4/vectrune-linux-arm64.tar.gz"
      sha256 "737fc4bd26f80f1c1306e9527b3dc6aeca0538304c469cdabac5ac7c5f799b67"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.4.4/vectrune-linux-x86_64.tar.gz"
      sha256 "e55c4fbcddcbc27a424f9a22ba987441ae94ab03f68a1ce5e42aca03fd0901c0"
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
