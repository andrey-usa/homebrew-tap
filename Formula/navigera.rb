class Navigera < Formula
  desc "Drive Chrome and Electron apps from the command line: open pages, click, fill in forms and call APIs, one short command per step. For AI agents, scripts and people."
  homepage "https://navigera.dev/"
  version "0.23.11"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.11/navigera-x86_64-apple-darwin.tar.gz"
      sha256 "31fed8bd642385838b327f03d503565d2c37395384fe821517191e2d12790031"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.11/navigera-aarch64-apple-darwin.tar.gz"
      sha256 "5d2c6f7b1de56ba962dd1d5e9adf9115748ded7e1f46a247c027cd6f835931fe"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.11/navigera-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3f844a01f16f05268f47f8be7cb3af66f60c82cdfd280f2e80a0cd6f3f021117"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.11/navigera-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3b43ad2513c4c075a049c9eb9c4531c43bb8edc7940606216deab1b96e8e641e"
    end
  end

  def install
    bin.install "navigera"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/navigera --version")
  end
end
