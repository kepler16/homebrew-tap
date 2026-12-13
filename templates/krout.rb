class Krout < Formula
  desc "Reverse proxy and DNS server for stable local .test domains"
  homepage "https://github.com/kepler16/krout"
  license "MIT"
  version "{{version}}"

  on_macos do
    if Hardware::CPU.intel?
      url "{{macos-amd64-url}}"
      sha256 "{{macos-amd-sha}}"
    end
    if Hardware::CPU.arm?
      url "{{macos-arm64-url}}"
      sha256 "{{macos-arm-sha}}"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "{{linux-amd64-url}}"
      sha256 "{{linux-amd-sha}}"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "{{linux-arm64-url}}"
      sha256 "{{linux-arm-sha}}"
    end
  end

  def install
    bin.install "krout"
  end
end
