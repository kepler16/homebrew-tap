class Krout < Formula
  desc "Reverse proxy and DNS server for stable local .test domains"
  homepage "https://github.com/kepler16/krout"
  license "MIT"
  version "2026.12.13.2"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kepler16/krout/releases/download/2026.12.13.2/krout-macos-amd64.tar.gz"
      sha256 "186cf47f845139e8ae2d9c7eeb1a5e31f8c3a5969332b26ee5ad7b3be88e8b5b"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kepler16/krout/releases/download/2026.12.13.2/krout-macos-arm64.tar.gz"
      sha256 "1e25ec26caad50fdabca1d21554ac6b2f6e3f1394c9875191a9c8f4fd8d3272a"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/kepler16/krout/releases/download/2026.12.13.2/krout-linux-amd64.tar.gz"
      sha256 "ab13e80c9aef67ee36bed4a79e94d1c2b28a68242ac49f1a5b142e0ba71138d2"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/kepler16/krout/releases/download/2026.12.13.2/krout-linux-arm64.tar.gz"
      sha256 "f4ba2773cd208479cb79ef7a6cb3b2f4b59c7f6308157711c98539cd5810d635"
    end
  end

  def install
    bin.install "krout"
  end
end
