class Navigera < Formula
  desc "Drive Chrome and Electron apps from the command line: open pages, click, fill in forms and call APIs, one short command per step. For AI agents, scripts and people."
  homepage "https://navigera.dev/"
  version "0.23.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.2/navigera-x86_64-apple-darwin.tar.gz"
      sha256 "392c89dd1a8d4108583deeccc070e9140d9a727c2566e32b216751c29ec96530"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.2/navigera-aarch64-apple-darwin.tar.gz"
      sha256 "b762425ec7bb3c5d7d5c3608ad93581efc15b7df9a18a6aae419d3b9e4be378a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.2/navigera-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0f7d9c83529945c74a0a8702307a5dcb81b3af17eb7a05ebef1ee4c6c0e8979d"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.2/navigera-aarch64-unknown-linux-musl.tar.gz"
      sha256 "38e40d9d577e3a4ecf219e585e6b9dd98a912895640a2fd55a25541ca2361a07"
    end
  end

  def install
    bin.install "navigera"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/navigera --version")
  end
end
