class Kmono < Formula
  desc "Clojure monorepo tool"
  homepage "https://github.com/kepler16/kmono"
  license "MIT"
  version "4.12.3"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kepler16/kmono/releases/download/v4.12.3/kmono-macos-amd64.tar.gz"
      sha256 "81b92030a62fecfe0eb81fb346b7384f32321fd15e7ff4514c84bac2a6dd9fe2"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kepler16/kmono/releases/download/v4.12.3/kmono-macos-arm64.tar.gz"
      sha256 "042496ad887548b25cac7cd55835c88e64e50042e7a60d5d43c12e67f88f1c3b"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/kepler16/kmono/releases/download/v4.12.3/kmono-linux-amd64.tar.gz"
      sha256 "3aa5d62e4594f69805ba9e7b3c0fd5e5c15f40457fc398e7b7d419eb0c216908"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/kepler16/kmono/releases/download/v4.12.3/kmono-linux-arm64.tar.gz"
      sha256 "e4a9aff05279898ed7f838517ec5e741f0dc91985931969aa623b09e93e6da16"
    end
  end

  def install
    bin.install "kmono"
  end
end
