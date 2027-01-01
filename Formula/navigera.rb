class Navigera < Formula
  desc "Drive Chrome and Electron apps from the command line: open pages, click, fill in forms and call APIs, one short command per step. For AI agents, scripts and people."
  homepage "https://navigera.dev/"
  version "0.23.8"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.8/navigera-x86_64-apple-darwin.tar.gz"
      sha256 "8ff2c6585ea280d2468992a11eeff80c3b4430bff4153d37bfdf88dfd716d10c"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.8/navigera-aarch64-apple-darwin.tar.gz"
      sha256 "dd59d2836c2c75caace00ab09ffe9b07e06ea5faa9d6885229adf4095ff8ed6d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.8/navigera-x86_64-unknown-linux-musl.tar.gz"
      sha256 "61193597a5223f1d26afadd8b3a101dde776e32642244bd2cdf830e6eba34916"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.8/navigera-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d1c306c7391d6c8ad068e3a9e51525bb2ddd2198a3e78f1fcf47c5bc5763ac16"
    end
  end

  def install
    bin.install "navigera"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/navigera --version")
  end
end
