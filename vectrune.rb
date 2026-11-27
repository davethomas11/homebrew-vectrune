class Vectrune < Formula
  desc "VectRune CLI tool"
  homepage "https://github.com/davethomas11/vectrune"
  version "0.3.13"

  on_macos do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.13/vectrune-macos-arm64.tar.gz"
      sha256 "c6aa1de07c5895f5fc01075e92e1926186b0fd6101b1b05ba6e94f18296ef410"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.13/vectrune-macos-x86_64.tar.gz"
      sha256 "4fcd951d4d63fa694a7eaa5cdba0fa614299951d8cdd11a6c5535414a2372936"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.13/vectrune-linux-arm64.tar.gz"
      sha256 "8a6fcc0bb8f663a8652f6b2b398b6d41995a4b6ad78f4211422220431dc61fbd"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.13/vectrune-linux-x86_64.tar.gz"
      sha256 "b90214c7db587a7f711413128a29ad85c364807585d0cbeddf81dc4795f18f0b"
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
