class Bitti < Formula
  desc "Plain-text web tests that run on real Chrome through navigera: one native binary, no Node."
  homepage "https://andrey-usa.github.io/bitti/"
  version "0.10.3"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.10.3/bitti-x86_64-apple-darwin.tar.gz"
      sha256 "182c032c648e19dafd77b8507432d5060e9d15b479e875988d94afaa6bdd0981"
    end
    on_arm do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.10.3/bitti-aarch64-apple-darwin.tar.gz"
      sha256 "35c7ed739056d9ddf2eefe41f22eeb05b3c7773c2c0c2b99a6c79641188d616e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.10.3/bitti-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7ff0095885a5919adb4bacb3ad4891f60f403579f64c0894fbac3f9e547bb75f"
    end
    on_arm do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.10.3/bitti-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ab02ff078c6c37f04c37622aa2ea0e007ed4461d6376cc93ddf543da451eaeb2"
    end
  end

  def install
    bin.install "bitti"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitti --version")
  end
end
