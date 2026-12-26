class Compara < Formula
  desc "Compare two tables (CSV, NDJSON, Parquet) on a composite key: counts, per-column statistics and a self-contained HTML report."
  homepage "https://andrey-usa.github.io/compara/"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/compara/releases/download/v0.11.0/compara-x86_64-apple-darwin.tar.gz"
      sha256 "f7828b3b56509caf947fb26fd896542bcfe9e8304da293e42adb1164059f9eca"
    end
    on_arm do
      url "https://github.com/andrey-usa/compara/releases/download/v0.11.0/compara-aarch64-apple-darwin.tar.gz"
      sha256 "8bb5d459964cdf1d6afcb05b80d103dc8928ee00f9e35d46bd89276c7105fc63"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/compara/releases/download/v0.11.0/compara-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c6ff1b4d663b830ed019dc12a0f0bf1df642ab775fa1cba80e20e598f91a93d1"
    end
    on_arm do
      url "https://github.com/andrey-usa/compara/releases/download/v0.11.0/compara-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c703b3b51bad17319447b36e61d06690cd87831da24e0c46e8800d9957a5952f"
    end
  end

  def install
    bin.install "compara"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/compara --version")
  end
end
