class Bitti < Formula
  desc "Plain-text web tests that run on real Chrome through navigera: one native binary, no Node."
  homepage "https://andrey-usa.github.io/bitti/"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.8.0/bitti-x86_64-apple-darwin.tar.gz"
      sha256 "5ea4b1246843718c7a61a862f4e1d8036a4ac6748f5f54a454a915746dcbb277"
    end
    on_arm do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.8.0/bitti-aarch64-apple-darwin.tar.gz"
      sha256 "b17d3a3ed790c618665e03c60e12e271b9bd4e7985513278a26cc06ea15bb828"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.8.0/bitti-x86_64-unknown-linux-musl.tar.gz"
      sha256 "745bc6b1f173ab229917fd37d75ce7534a6362c02e6a4109d1dbd99aba160c0f"
    end
    on_arm do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.8.0/bitti-aarch64-unknown-linux-musl.tar.gz"
      sha256 "097265c8433bfdc257907219adc5c88e4bf9e09368fb82d695ceb9346a91c625"
    end
  end

  def install
    bin.install "bitti"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitti --version")
  end
end
