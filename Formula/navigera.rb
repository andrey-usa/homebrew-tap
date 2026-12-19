class Navigera < Formula
  desc "Drive headless Chrome and Electron apps from the shell, one command per step: a native Rust CDP CLI for AI agents (accessibility-tree refs, sessions, tabs, iframes, dialogs) plus a JSON-lines serve mode."
  homepage "https://andrey-usa.github.io/navigera/"
  version "0.20.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.20.0/navigera-x86_64-apple-darwin.tar.gz"
      sha256 "17eebbb2ef47284d1ebf3c726fb53adeeaf3335da93ccb07ed37627cde3676dd"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.20.0/navigera-aarch64-apple-darwin.tar.gz"
      sha256 "94ad4e2cda5f07fbe58f23870580412752d0ec688d4875fa5429b8b9eb9d8f12"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.20.0/navigera-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cc2906dcd5c702169fbe9cc29b58e61d0092c84cbbc6f142e91ef6cd44e4eba7"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.20.0/navigera-aarch64-unknown-linux-musl.tar.gz"
      sha256 "81db24f018338eb25275c4ad08fda474eda99f33ae696818ae6f8834ff534365"
    end
  end

  def install
    bin.install "navigera"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/navigera --version")
  end
end
