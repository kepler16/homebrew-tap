class Kmono < Formula
  desc "Clojure monorepo tool"
  homepage "https://github.com/kepler16/kmono"
  license "MIT"
  version "4.12.2"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kepler16/kmono/releases/download/v4.12.2/kmono-macos-amd64.tar.gz"
      sha256 "d0a4445eafde93cefb17ce99020617701588213b1ba1bfb42137f1a3e85decdd"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kepler16/kmono/releases/download/v4.12.2/kmono-macos-arm64.tar.gz"
      sha256 "72eb3692a940fb771932dedb13009551b2ddde5ffeddaa4858f59a38ac72a8eb"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/kepler16/kmono/releases/download/v4.12.2/kmono-linux-amd64.tar.gz"
      sha256 "9fb551d3fdabc3323e290c83d428028e8e5b6352b313d65f6909c8a3804cd963"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/kepler16/kmono/releases/download/v4.12.2/kmono-linux-arm64.tar.gz"
      sha256 "75e9b062ee587de0470676559f616c1fedee39ca9adbaeb2ad7b20006a65a118"
    end
  end

  def install
    bin.install "kmono"
  end
end
