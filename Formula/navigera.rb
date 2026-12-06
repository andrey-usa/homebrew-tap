class Navigera < Formula
  desc "Drive headless Chrome and Electron apps from the shell, one command per step: a native Rust CDP CLI for AI agents (accessibility-tree refs, sessions, tabs, iframes, dialogs) plus a JSON-lines serve mode."
  homepage "https://andrey-usa.github.io/navigera/"
  version "0.19.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.19.0/navigera-x86_64-apple-darwin.tar.gz"
      sha256 "965ebd99ceda19e73b6eac998f4c96e08a39761fc873a9aca12ecde69e5b384a"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.19.0/navigera-aarch64-apple-darwin.tar.gz"
      sha256 "e548019042d9c44ac24485e968937371fb95c5557d82a37a8675a8a00621cf26"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.19.0/navigera-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a3fed6372ae79ae3570359900714a7808474f18f4453efcd4fab16c9adb68e2a"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.19.0/navigera-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a194d265097ce6ee6db98c2b244c00a3477ffa6072a2e2bd993d229bf04acbd2"
    end
  end

  def install
    bin.install "navigera"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/navigera --version")
  end
end
