class Navigera < Formula
  desc "Drive Chrome and Electron apps from the command line: open pages, click, fill in forms and call APIs, one short command per step. For AI agents, scripts and people."
  homepage "https://navigera.dev/"
  version "0.23.4"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.4/navigera-x86_64-apple-darwin.tar.gz"
      sha256 "f401ceef78d7c557ea13ed7736301fb03a934e1bde7bc15c5ac02f780d9b0e6d"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.4/navigera-aarch64-apple-darwin.tar.gz"
      sha256 "b4bf00c9dc1882946f9b98966bef9b5975b071cb76b0db50383db5be12cd5cc7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.4/navigera-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3b5c6abc613c2c979ee80f1f5c7c00401bdfbbd0904ea6880beb54ba4884a351"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.4/navigera-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8f3dae9e27c437b83c93cf20ed5ec0b287b1754c28ab4fbc0a00ec6aee55ee66"
    end
  end

  def install
    bin.install "navigera"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/navigera --version")
  end
end
