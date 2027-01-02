class Navigera < Formula
  desc "Drive Chrome and Electron apps from the command line: open pages, click, fill in forms and call APIs, one short command per step. For AI agents, scripts and people."
  homepage "https://navigera.dev/"
  version "0.23.10"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.10/navigera-x86_64-apple-darwin.tar.gz"
      sha256 "cc70d560e2653ae36fcec0512dd0493f2e8dc9dcdaa00dc7ce63bb6017028ab4"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.10/navigera-aarch64-apple-darwin.tar.gz"
      sha256 "4f9242db3bbca3689a118a87d17148ec54f729de7cd4e675934781255137506f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.10/navigera-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4f09b40ad3d4a301eaca83bb80dbdefb6a88cf227196b4b38d574fdc0b6fbbe8"
    end
    on_arm do
      url "https://github.com/andrey-usa/navigera/releases/download/v0.23.10/navigera-aarch64-unknown-linux-musl.tar.gz"
      sha256 "96574cb9e1b62824d75ecd2327597ca1e8bfe15ae5627f53bf447a33d5b0c4e7"
    end
  end

  def install
    bin.install "navigera"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/navigera --version")
  end
end
