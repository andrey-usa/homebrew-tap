class Bitti < Formula
  desc "Plain-text web tests that run on real Chrome through navigera: one native binary, no Node."
  homepage "https://andrey-usa.github.io/bitti/"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.9.0/bitti-x86_64-apple-darwin.tar.gz"
      sha256 "122ff6c4a7ad5e2449487c4e54b8e470579e0a64ab94ac3181eb12d5563e8435"
    end
    on_arm do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.9.0/bitti-aarch64-apple-darwin.tar.gz"
      sha256 "1cc628a7a1f06fcf41e10cc3fe358970f182daa536c20731f91f3508bdac2c60"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.9.0/bitti-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8436c57433980dd17207e2cca6c69979eb8d2f00391afa4b810c56c4cf06733f"
    end
    on_arm do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.9.0/bitti-aarch64-unknown-linux-musl.tar.gz"
      sha256 "df7af49aad1c3bf48ebccd308b92902a041f058020754f093f21f86bc5ef4357"
    end
  end

  def install
    bin.install "bitti"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitti --version")
  end
end
