class Bitti < Formula
  desc "Plain-text web tests that run on real Chrome through navigera: one native binary, no Node."
  homepage "https://andrey-usa.github.io/bitti/"
  version "0.9.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.9.2/bitti-x86_64-apple-darwin.tar.gz"
      sha256 "d55e036dbd574a4266375e773fa818f817fc764a94159ae30c51e67f455a4ad2"
    end
    on_arm do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.9.2/bitti-aarch64-apple-darwin.tar.gz"
      sha256 "0b149bf8b7df0aec7d32867cbe51d185e656e04a86377433ae5a0b2a1c1091fb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.9.2/bitti-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1494db9fc08e2d2e5964a49bcbcc9a124516b106c81ee52e9478e2510b8f6397"
    end
    on_arm do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.9.2/bitti-aarch64-unknown-linux-musl.tar.gz"
      sha256 "264d47564fa19494478bd701f48136e8cebb6f2194550ed48fabab768b16ed30"
    end
  end

  def install
    bin.install "bitti"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitti --version")
  end
end
