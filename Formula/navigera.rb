class Navigera < Formula
  desc "Drive Chrome and Electron apps from the command line: open pages, click, fill in forms and call APIs, one short command per step. For AI agents, scripts and people."
  homepage "https://navigera.dev/"
  version "0.23.9"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.9/navigera-x86_64-apple-darwin.tar.gz"
      sha256 "4b86d6ded583989090b97b2d8cefcbb9d65303ee11c629a683b539f0731422dd"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.9/navigera-aarch64-apple-darwin.tar.gz"
      sha256 "629f4cef679779c98f6ebccb218b76eaa81de72ff3966a14bc9b06b24eb692d7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.9/navigera-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b4f4f5ab3cef6ddae2db5e2d8f2d0bb77901fc2bc94dac6d199040ac6bf3f60b"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.9/navigera-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b706c99f99f6bb926aa9169aa0e97224b655143ac24321d89ca34243b1f0d962"
    end
  end

  def install
    bin.install "navigera"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/navigera --version")
  end
end
