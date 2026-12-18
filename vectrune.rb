class Vectrune < Formula
  desc "VectRune CLI tool"
  homepage "https://github.com/davethomas11/vectrune"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.4.0/vectrune-macos-arm64.tar.gz"
      sha256 "8ce4bb40624669c4bcef05890ba44bcaa3137e4a5021e5a48cbda666a8ec714e"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.4.0/vectrune-macos-x86_64.tar.gz"
      sha256 "b515a371789a9dbe4b13c444f27cb057a3551397d3d2fae0e22e0dec3a5a0896"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.4.0/vectrune-linux-arm64.tar.gz"
      sha256 "b8023e0ddbbd98a655d517c238a1b145fa588e1c36ded73b6a7e3a8f0aa1c5d9"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.4.0/vectrune-linux-x86_64.tar.gz"
      sha256 "b5f3562b1d21f4a89e1977653c17da8cd97fb3ae19b5ed1a0f321fb10a19b3ff"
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
