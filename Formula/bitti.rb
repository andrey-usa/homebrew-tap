class Bitti < Formula
  desc "Plain-text web tests that run on real Chrome through navigera: one native binary, no Node."
  homepage "https://andrey-usa.github.io/bitti/"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.10.0/bitti-x86_64-apple-darwin.tar.gz"
      sha256 "9b8fe06ca46e6eff9ad2ae59a42a2ca600f601201bcd1474532dbd10a5284c7f"
    end
    on_arm do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.10.0/bitti-aarch64-apple-darwin.tar.gz"
      sha256 "04699bef71749ecba6070141a49a84e55e2753e59cbb7804aad6cd2894aa0022"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.10.0/bitti-x86_64-unknown-linux-musl.tar.gz"
      sha256 "39ebef44eff2340739713ed77e85e8ba58062203ce5ecdece02181af68c786cb"
    end
    on_arm do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.10.0/bitti-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f5827ef88b8ea3d67c8e56f7c5017e33f2291d3c454cff1678720320a38e31c7"
    end
  end

  def install
    bin.install "bitti"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitti --version")
  end
end
