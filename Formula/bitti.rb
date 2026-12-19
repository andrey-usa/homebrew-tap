class Bitti < Formula
  desc "Plain-text web tests that run on real Chrome through navigera: one native binary, no Node."
  homepage "https://andrey-usa.github.io/bitti/"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.7.0/bitti-x86_64-apple-darwin.tar.gz"
      sha256 "eef2c26cc4b8163c90205283ae848c6b4292ac65a85d8c4cf371fbb4864a94f2"
    end
    on_arm do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.7.0/bitti-aarch64-apple-darwin.tar.gz"
      sha256 "d5ff67610b420e5ca64e0766fc872d20ffdd638e6e447b4443bb10fa31fdfbdc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.7.0/bitti-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a0ed75869e2fded9ed2dd1631705992f584b11567002433fa9d661777df94873"
    end
    on_arm do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.7.0/bitti-aarch64-unknown-linux-musl.tar.gz"
      sha256 "efb4b855a5506408a6e614a99e749f474809b5657a7a2f9d9d2186b3c6386b7c"
    end
  end

  def install
    bin.install "bitti"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitti --version")
  end
end
