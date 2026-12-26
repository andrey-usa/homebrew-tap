class Navigera < Formula
  desc "Drive Chrome and Electron apps from the command line: open pages, click, fill in forms and call APIs, one short command per step. For AI agents, scripts and people."
  homepage "https://navigera.dev/"
  version "0.23.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.0/navigera-x86_64-apple-darwin.tar.gz"
      sha256 "119864a574e9069364681ab14bf42fd70f72d28e905c0de0fcc163d523798a0c"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.0/navigera-aarch64-apple-darwin.tar.gz"
      sha256 "10f8faea4a0609a47ef905edf533ee4e5da8d85597a3cee7a8edfa6fd58a5ace"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.0/navigera-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e1eccd1b4eaa1494f9bc8fb8bd7548c5cc08226e653959b19851c0292896587f"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.0/navigera-aarch64-unknown-linux-musl.tar.gz"
      sha256 "acdd041f478e5cbe66e684d3fc8aa967b55c6e6d64ba21eeb6d4b9c7ec7cd3a2"
    end
  end

  def install
    bin.install "navigera"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/navigera --version")
  end
end
