class Bitti < Formula
  desc "Plain-text web tests that run on real Chrome through navigera: one native binary, no Node."
  homepage "https://andrey-usa.github.io/bitti/"
  version "0.10.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.10.1/bitti-x86_64-apple-darwin.tar.gz"
      sha256 "16423ac1333c380f0ac4e0a66d9234c9d4c7a2e1146c31e897a20404c83c6253"
    end
    on_arm do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.10.1/bitti-aarch64-apple-darwin.tar.gz"
      sha256 "3e0889b2592d07375a1021dee77f82a10b67bf6119f6ef3715ec7bb44dade6c3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.10.1/bitti-x86_64-unknown-linux-musl.tar.gz"
      sha256 "11e7fd594491fca79f97939db0da03b9c7a02ea054720b2ba2bee46ccd3d4deb"
    end
    on_arm do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.10.1/bitti-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e6f66e707a97eb53ab75c33857c40d526e57a003543fb95af63a2aaf6a98b83a"
    end
  end

  def install
    bin.install "bitti"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitti --version")
  end
end
