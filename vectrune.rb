class Vectrune < Formula
  desc "VectRune CLI tool"
  homepage "https://github.com/davethomas11/vectrune"
  version "0.3.17"

  on_macos do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.17/vectrune-macos-arm64.tar.gz"
      sha256 "4583078c1977fa50cd74712d61e3529375e336ba8bc9f79c72d2a052c3d12c66"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.17/vectrune-macos-x86_64.tar.gz"
      sha256 "cfb8f221bf47ce9206a7f07de1345a2e0317ebc51aa911abe32694c93ada1449"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.17/vectrune-linux-arm64.tar.gz"
      sha256 "d441f84d336a42798233a8376edb6c368f3186f064304aee5ce45ef008759454"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.3.17/vectrune-linux-x86_64.tar.gz"
      sha256 "9c50a4bffd1e959fc4baf21cb38c35eedd16836034f4647cfb77d2f88cf11245"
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
