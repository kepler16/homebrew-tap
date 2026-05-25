class Kl < Formula
  desc "Container orchestration and networking for micro-service development"
  homepage "https://github.com/kepler16/kl"
  license "MIT"
  version "2.15.2"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kepler16/kl/releases/download/v2.15.2/kl-macos-amd64.tar.gz"
      sha256 "681b41e34cb8dd1f9af2ff97f367cf50dbe94697570a4ea351c9ab0a50d4bcad"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kepler16/kl/releases/download/v2.15.2/kl-macos-arm64.tar.gz"
      sha256 "50e171c2e715059998932360f528b3902d0669d0d704f9772b254ed7ad126558"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/kepler16/kl/releases/download/v2.15.2/kl-linux-amd64.tar.gz"
      sha256 "8ab2bf80e9fd1bd984e6d7caa9078eb01158a7f6111da5359ae73ac8022ae2c1"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/kepler16/kl/releases/download/v2.15.2/kl-linux-arm64.tar.gz"
      sha256 "113b97b9c0b256b901a693bf56319794da2b8efc937638dbc688110f3073e403"
    end
  end

  def install
    bin.install "kl"
  end
end
