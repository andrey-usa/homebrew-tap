class Navigera < Formula
  desc "Drive Chrome and Electron apps from the command line: open pages, click, fill in forms and call APIs, one short command per step. For AI agents, scripts and people."
  homepage "https://andrey-usa.github.io/navigera/"
  version "0.21.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.21.0/navigera-x86_64-apple-darwin.tar.gz"
      sha256 "45d3e221f3650e61f6f460ef6bc7893ad61827b311dd2be35a993175d280f975"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.21.0/navigera-aarch64-apple-darwin.tar.gz"
      sha256 "235723564a6b41f594be98f30a77430092f4fe3d0f7e6d105338d1c49eb54733"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.21.0/navigera-x86_64-unknown-linux-musl.tar.gz"
      sha256 "baa3dc1987153865002c0e4eed8af4afc823b24cbdddf59da59bbb34f2eb1fbd"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.21.0/navigera-aarch64-unknown-linux-musl.tar.gz"
      sha256 "39ed974736ff66cfad6b481cfa9cf0573a8809228c41705f00b7d1cfce29f2f0"
    end
  end

  def install
    bin.install "navigera"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/navigera --version")
  end
end
