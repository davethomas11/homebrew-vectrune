class Vectrune < Formula
  desc "VectRune CLI tool"
  homepage "https://github.com/davethomas11/vectrune"
  version "0.4.3"

  on_macos do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.4.3/vectrune-macos-arm64.tar.gz"
      sha256 "49dd86d61e734b7d23805a572c0a8254c491e7d6b6c082f5c07c318e0c622b1e"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.4.3/vectrune-macos-x86_64.tar.gz"
      sha256 "9916396f400cc2b297517ac5c4e2e51f678719c09afff124fd57ce75fff73747"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.4.3/vectrune-linux-arm64.tar.gz"
      sha256 "34568d7286ca9e03d703f622f93a8b7fcfd71edebbbaf6df793f71b530b79394"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.4.3/vectrune-linux-x86_64.tar.gz"
      sha256 "59fd1a3d93e88bfb6e18afdd903845de9eed57514039e95720e76c596a39e9eb"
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
