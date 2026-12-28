class Navigera < Formula
  desc "Drive Chrome and Electron apps from the command line: open pages, click, fill in forms and call APIs, one short command per step. For AI agents, scripts and people."
  homepage "https://navigera.dev/"
  version "0.23.3"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.3/navigera-x86_64-apple-darwin.tar.gz"
      sha256 "8b3185a5b19a89506bab2745390642c39ac42b231f42c675d1fe648b8fb08e0a"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.3/navigera-aarch64-apple-darwin.tar.gz"
      sha256 "8c0392ea0e11f37ca7209d451355643495eaf2c7712fac77b77c6d2ff727dc55"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.3/navigera-x86_64-unknown-linux-musl.tar.gz"
      sha256 "acc1f87a32881a96f2cf3db8f5cf8bacb9134a86a97ffad3548cb4da2a0db1fc"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.3/navigera-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b26ddc09aa322ce5f2f889e41458766fbdac742347247c6b34c437f30ef3b763"
    end
  end

  def install
    bin.install "navigera"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/navigera --version")
  end
end
