class Vectrune < Formula
  desc "VectRune CLI tool"
  homepage "https://github.com/davethomas11/vectrune"
  version "0.3.15"

  on_macos do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.15/vectrune-macos-arm64.tar.gz"
      sha256 "1706e688da23cc796a3d8662afc7c11323999e222af030d3cd2ac1f4d680ae7a"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.15/vectrune-macos-x86_64.tar.gz"
      sha256 "05fbf153d3d5df60d483e51e164c5f44939d6eca29ba4d5cbf449f750429049f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.15/vectrune-linux-arm64.tar.gz"
      sha256 "1ea80a53c6e06205cdbbf46c0dc0510701f06e42717f51f785c0d8c58076b607"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.15/vectrune-linux-x86_64.tar.gz"
      sha256 "9dfcbd1f1aebcbc5641c0e7e3c68372bea943132a008d05c416fabe2c4c5d4cd"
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
