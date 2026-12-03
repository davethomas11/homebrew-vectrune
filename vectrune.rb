class Vectrune < Formula
  desc "VectRune CLI tool"
  homepage "https://github.com/davethomas11/vectrune"
  version "0.3.16"

  on_macos do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.16/vectrune-macos-arm64.tar.gz"
      sha256 "267be1cb735ede2dba7c17318d81415f62d289470ebb16656418d455003537c4"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.16/vectrune-macos-x86_64.tar.gz"
      sha256 "e0e210d9156448a532595cfe0db09c29d3dd909e4395da510f9ee36917b3474e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.16/vectrune-linux-arm64.tar.gz"
      sha256 "7cfc7400998b86fcbf0ab84aee5500c64805eb31bd54b074b749d0fb5d280a6c"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.16/vectrune-linux-x86_64.tar.gz"
      sha256 "8c38a6d15f08bb4ffed72493b2939b66793bd313b294302fe9dc17d7a5a72ee3"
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
