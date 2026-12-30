class Navigera < Formula
  desc "Drive Chrome and Electron apps from the command line: open pages, click, fill in forms and call APIs, one short command per step. For AI agents, scripts and people."
  homepage "https://navigera.dev/"
  version "0.23.5"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.5/navigera-x86_64-apple-darwin.tar.gz"
      sha256 "6be9daee71142f32f2283991b6bb9baa218a4827a0d76e6af0835b4650023e49"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.5/navigera-aarch64-apple-darwin.tar.gz"
      sha256 "b342235d1d5f5d0a745146f2b211221e45eaa47cb584dca749ff4b47d07cad9f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.5/navigera-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1413a7a2442969bb41bdd29b237c890a67f57e1c454d0d70e01d9fc45b65c3c1"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.5/navigera-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ce84bd642e9a91fcd935c8c720d34b31249a9cbb7be6d383fca1a42569e3c792"
    end
  end

  def install
    bin.install "navigera"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/navigera --version")
  end
end
