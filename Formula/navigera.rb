class Navigera < Formula
  desc "Drive Chrome and Electron apps from the command line: open pages, click, fill in forms and call APIs, one short command per step. For AI agents, scripts and people."
  homepage "https://navigera.dev/"
  version "0.22.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.22.0/navigera-x86_64-apple-darwin.tar.gz"
      sha256 "c87c648e569f648935513305fab9814900c906b0de38dbec5087cc4876e6292d"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.22.0/navigera-aarch64-apple-darwin.tar.gz"
      sha256 "1c5f8aec64e17e7fdb00f97ce7543e9b940fdba0588d40ee88a00648579e0b7e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.22.0/navigera-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3384bcbf6aa0d9656ef1993cb75f242025dbbfb5e5debeb8e010763f87162466"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.22.0/navigera-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dbdfeb481526f7c1c76295e696255e1a0506f13f889a4c0bd41e0c89d03df3c3"
    end
  end

  def install
    bin.install "navigera"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/navigera --version")
  end
end
