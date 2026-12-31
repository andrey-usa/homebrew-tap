class Navigera < Formula
  desc "Drive Chrome and Electron apps from the command line: open pages, click, fill in forms and call APIs, one short command per step. For AI agents, scripts and people."
  homepage "https://navigera.dev/"
  version "0.23.7"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.7/navigera-x86_64-apple-darwin.tar.gz"
      sha256 "a4e9483186782193bad7bced8ddbbc50d0f0032ad7f09033f08c189094804c33"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.7/navigera-aarch64-apple-darwin.tar.gz"
      sha256 "c5f7aea42417059fd29c005a73b7f13bdf3bae79cf00a949ed7854cdc7fdb14d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.7/navigera-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b2ef53ebb3847239d434b6f36077dd665ad131ab59ddccffea1d60ccceaf9649"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.7/navigera-aarch64-unknown-linux-musl.tar.gz"
      sha256 "deabee53c1785f0708a9076eafedf5046ee06bd9b9f5ac48282841b96094a71b"
    end
  end

  def install
    bin.install "navigera"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/navigera --version")
  end
end
