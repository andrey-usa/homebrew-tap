class Bitti < Formula
  desc "Plain-text web tests that run on real Chrome through navigera: one native binary, no Node."
  homepage "https://andrey-usa.github.io/bitti/"
  version "0.10.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.10.2/bitti-x86_64-apple-darwin.tar.gz"
      sha256 "67abca75620439ee321f4770a4a27d69430f0512e8086ee46a240eb9fd5cfbec"
    end
    on_arm do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.10.2/bitti-aarch64-apple-darwin.tar.gz"
      sha256 "4719b9e87ecc28b352a885aa35f08209c6ab81c4d6fe5d0f46679fda2044f8fd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.10.2/bitti-x86_64-unknown-linux-musl.tar.gz"
      sha256 "08239bc86ba75b67f9adf4da37639c5bde990325a0d5d9281e1118ff9463f57c"
    end
    on_arm do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.10.2/bitti-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cb9d53e710c85d772dcacc1947b698e5c9ff1662965c5bf552144653e6a8024d"
    end
  end

  def install
    bin.install "bitti"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitti --version")
  end
end
