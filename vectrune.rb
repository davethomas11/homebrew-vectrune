class Vectrune < Formula
  desc "VectRune CLI tool"
  homepage "https://github.com/davethomas11/vectrune"
  version "0.3.19"

  on_macos do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.19/vectrune-macos-arm64.tar.gz"
      sha256 "052829fb5b74673d7e12e86ac767acc1fa83f207bee1482d912175072cb9bafb"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.19/vectrune-macos-x86_64.tar.gz"
      sha256 "2a7ea1ba39afb26fb7cfd7bb4995588982c68874f9087cc649027dc9f7c8c7c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.19/vectrune-linux-arm64.tar.gz"
      sha256 "bea718fe04536f8aef3dc3061631897b36877b77cdad5f1509534c0941970f4d"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.19/vectrune-linux-x86_64.tar.gz"
      sha256 "ba66a1f72db3b4fe2ec5a73d28401569ca6a510f8ca4ebd3113684312fc46010"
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
