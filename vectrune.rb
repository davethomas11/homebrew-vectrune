class Vectrune < Formula
  desc "VectRune CLI tool"
  homepage "https://github.com/davethomas11/vectrune"
  version "0.3.18"

  on_macos do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.18/vectrune-macos-arm64.tar.gz"
      sha256 "6df753b63da6c1c7d09a39cbf384e2fd51e494ddbe671546e66a13d087674853"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.18/vectrune-macos-x86_64.tar.gz"
      sha256 "75593774599d758b9484251c2650d4c01b28981f8ed6494bdf280c821a1330e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.18/vectrune-linux-arm64.tar.gz"
      sha256 "aefca73b638b4e41c77787c4186ba4dfb901a11f41da9dbf4363251b3c40e7bd"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.18/vectrune-linux-x86_64.tar.gz"
      sha256 "34429e91851913233712bf6df026b87b00f6d7dd729a3b6c7ecf16a5e5f5e165"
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
