class Kl < Formula
  desc "Container orchestration and networking for micro-service development"
  homepage "https://github.com/kepler16/kl"
  license "MIT"
  version "2.16.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kepler16/kl/releases/download/v2.16.0/kl-macos-amd64.tar.gz"
      sha256 "a978a07418d6bdebe3dafff1f139c23726f2c51f7488517c95c6b515c0b4abd2"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kepler16/kl/releases/download/v2.16.0/kl-macos-arm64.tar.gz"
      sha256 "641d73615d54683d15e8e6b1cd7de0725d6aebcf5d8750343b2dbb7d3c731281"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/kepler16/kl/releases/download/v2.16.0/kl-linux-amd64.tar.gz"
      sha256 "802cb2d68c1674e63f831857a011a828f08200d7ed21efc1a958d8e273aeba7d"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/kepler16/kl/releases/download/v2.16.0/kl-linux-arm64.tar.gz"
      sha256 "69e82699d66278821cf852667dd537ca35e5319fe98f46b6da6be5646f2cd027"
    end
  end

  def install
    bin.install "kl"
  end
end
