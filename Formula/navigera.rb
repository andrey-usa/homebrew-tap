class Navigera < Formula
  desc "Drive Chrome and Electron apps from the command line: open pages, click, fill in forms and call APIs, one short command per step. For AI agents, scripts and people."
  homepage "https://navigera.dev/"
  version "0.23.6"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.6/navigera-x86_64-apple-darwin.tar.gz"
      sha256 "b9df5cf8e58b41eb35ca11d7082befd8df35479f31b43cc3d237686ea02f3a61"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.6/navigera-aarch64-apple-darwin.tar.gz"
      sha256 "2274ff83e44924f6f0de832c495a0d265e01057fc84b95ad4fc104ecf07211b8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.6/navigera-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a745458c06f2437de6f15e9781e64c5d1ece54d9212099e571f658a27e7b3c48"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.6/navigera-aarch64-unknown-linux-musl.tar.gz"
      sha256 "64328c4f395d27c84094a7e26e64237194e438dd9d153c4144dd9235dd406bf5"
    end
  end

  def install
    bin.install "navigera"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/navigera --version")
  end
end
