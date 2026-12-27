class Navigera < Formula
  desc "Drive Chrome and Electron apps from the command line: open pages, click, fill in forms and call APIs, one short command per step. For AI agents, scripts and people."
  homepage "https://navigera.dev/"
  version "0.23.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.1/navigera-x86_64-apple-darwin.tar.gz"
      sha256 "7e1f8d04c4c21a9f6bca1b48acd538d6d56ebc70bb7b73aea36ff3416bfc11d0"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.1/navigera-aarch64-apple-darwin.tar.gz"
      sha256 "e701d5d815ef48dcfeca7495a54e33a6a2cc1d1631f7c979b2587d9dfc6f029a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.1/navigera-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1d1e48909607d931a66cba5dec4fbb6f6e33fef5496f75361647f304b1bfe9ca"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.1/navigera-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d0ff9ca858bc57e4302e8dcc7876c5e4c93e03fc7d4afb29d307676113d44c4b"
    end
  end

  def install
    bin.install "navigera"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/navigera --version")
  end
end
