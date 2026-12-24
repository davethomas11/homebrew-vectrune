class Vectrune < Formula
  desc "VectRune CLI tool"
  homepage "https://github.com/davethomas11/vectrune"
  version "0.4.1"

  on_macos do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.4.1/vectrune-macos-arm64.tar.gz"
      sha256 "e5f428b1e57487239d5a0dff3a8d3c801efdf01f4469344b1f291bb42b7940b4"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.4.1/vectrune-macos-x86_64.tar.gz"
      sha256 "ea99515332c52e6cd5a417eda52ff0dcb2ae1b81ff29923c4620ad9f1430677c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.4.1/vectrune-linux-arm64.tar.gz"
      sha256 "25f4135ba66989e19ef4fa0d0dd2f298081e889ac6ad09a31a5cfc9d8140042f"
    end

    on_intel do
      url "https://github.com/davethomas11/vectrune/releases/download/v0.4.1/vectrune-linux-x86_64.tar.gz"
      sha256 "abdf8e9099f22da6f2558fc3f15f85639211cfbd7cdbf26b0ef6ab9a84a80373"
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
