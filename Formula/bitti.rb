class Bitti < Formula
  desc "Plain-text web tests that run on real Chrome through navigera: one native binary, no Node."
  homepage "https://andrey-usa.github.io/bitti/"
  version "0.9.3"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.9.3/bitti-x86_64-apple-darwin.tar.gz"
      sha256 "83218d585bebe90b956a168789b8d2e0a435318f88da81e518490082a727c29f"
    end
    on_arm do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.9.3/bitti-aarch64-apple-darwin.tar.gz"
      sha256 "27a18b27a325fd7cc2d1fd3b2347432c1109f041006be8ee41fe89e0b65083e5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.9.3/bitti-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d8416ee1a776f7acf37dc55eb1efba3a0d8f67ed0309643b42b599d91682404b"
    end
    on_arm do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.9.3/bitti-aarch64-unknown-linux-musl.tar.gz"
      sha256 "622d992128e31f9a3f49c6d22ec9b5032bd40264178da018ad3b05897e8d5e9c"
    end
  end

  def install
    bin.install "bitti"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitti --version")
  end
end
