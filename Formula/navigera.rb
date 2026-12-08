class Navigera < Formula
  desc "Drive headless Chrome and Electron apps from the shell, one command per step: a native Rust CDP CLI for AI agents (accessibility-tree refs, sessions, tabs, iframes, dialogs) plus a JSON-lines serve mode."
  homepage "https://andrey-usa.github.io/navigera/"
  version "0.19.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.19.1/navigera-x86_64-apple-darwin.tar.gz"
      sha256 "aa734116c22285c5106e43b22f3b8520b15471fef33d51be71eb1648a6d1eefb"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.19.1/navigera-aarch64-apple-darwin.tar.gz"
      sha256 "7eaaeabd5be8b57010891399ac9a427297c64778a064194d6a4c2653558ff558"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.19.1/navigera-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4b92fc8955ca9a6d97de7064f41a60917554c7e5d0e8711354b6a08a582a613b"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.19.1/navigera-aarch64-unknown-linux-musl.tar.gz"
      sha256 "44fbd2513fac777b6f495703989ecce047510adbda2c26f5757390f5df35df10"
    end
  end

  def install
    bin.install "navigera"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/navigera --version")
  end
end
