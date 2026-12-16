class Vectrune < Formula
  desc "VectRune CLI tool"
  homepage "https://github.com/davethomas11/vectrune"
  version "0.3.20"

  on_macos do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.20/vectrune-macos-arm64.tar.gz"
      sha256 "186917a37e4e5404c621ea9cd58edc98b7f6aada087a4826a21c061da4fdc03a"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.20/vectrune-macos-x86_64.tar.gz"
      sha256 "3f962bf59ac6c8cc8b8f14a705c933ae4e96c2b16506852a38d9de867733a27d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.20/vectrune-linux-arm64.tar.gz"
      sha256 "92b0d2cc7f6e990f0a8dcdc9565121f88f45b9c2674b531563a5832185ddc275"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.20/vectrune-linux-x86_64.tar.gz"
      sha256 "c4c50eceebd411c8e3e4344fc071376ab5a86c368ea9e62ad8f95683e5418422"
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
