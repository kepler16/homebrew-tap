class Krout < Formula
  desc "Reverse proxy and DNS server for stable local .test domains"
  homepage "https://github.com/kepler16/krout"
  license "MIT"
  version "2026.12.13.8"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kepler16/krout/releases/download/2026.12.13.8/krout-macos-amd64.tar.gz"
      sha256 "88971bf5e7bb67a6ffe2d74946cdc6d3a93eb679caf0e1aceac0560765cf165b"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kepler16/krout/releases/download/2026.12.13.8/krout-macos-arm64.tar.gz"
      sha256 "bebeac7df19d7005920333d19771150f545320c58b33a29959a0d75e4d0e7f86"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/kepler16/krout/releases/download/2026.12.13.8/krout-linux-amd64.tar.gz"
      sha256 "7d4b312844aef2982d566127fbdc1c275b81b80c4ce00a7cf109509f36d31859"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/kepler16/krout/releases/download/2026.12.13.8/krout-linux-arm64.tar.gz"
      sha256 "b0e8cc8921999ee6ce7b37160f15e84b1ddd0ffb251152289e8ecceade1182fd"
    end
  end

  def install
    bin.install "krout"
  end
end
