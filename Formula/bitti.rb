class Bitti < Formula
  desc "Plain-text web tests that run on real Chrome through navigera: one native binary, no Node."
  homepage "https://andrey-usa.github.io/bitti/"
  version "0.9.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.9.1/bitti-x86_64-apple-darwin.tar.gz"
      sha256 "09491876365ae66a0aa4abf7f00704386888ef7c54ba3698496e84c66d781a2f"
    end
    on_arm do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.9.1/bitti-aarch64-apple-darwin.tar.gz"
      sha256 "dfd42628c4251fe79810bae2992f9087153deeb5f7c6ecdd083204cb6b182ecd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.9.1/bitti-x86_64-unknown-linux-musl.tar.gz"
      sha256 "02c419ad45712eb9fe80187dcd7cb9f7b51b246e6e2ac1491352158c37905f73"
    end
    on_arm do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.9.1/bitti-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6c29424db5c4991e5202b6ce32d25f865ba8a93665a8bb1e930e6bb183e9e3c3"
    end
  end

  def install
    bin.install "bitti"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitti --version")
  end
end
