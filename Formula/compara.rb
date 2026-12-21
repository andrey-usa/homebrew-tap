class Compara < Formula
  desc "Compare two tables (CSV, NDJSON, Parquet) on a composite key: counts, per-column statistics and a self-contained HTML report."
  homepage "https://andrey-usa.github.io/compara/"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/compara/releases/download/v0.10.0/compara-x86_64-apple-darwin.tar.gz"
      sha256 "1a93bc34bbdf6c5298df3dc491862b7b4efb1a0b8f287d787108dc7a02deb30c"
    end
    on_arm do
      url "https://github.com/andrey-usa/compara/releases/download/v0.10.0/compara-aarch64-apple-darwin.tar.gz"
      sha256 "1166fdd093f76b8f1f8dffb21f25ddfaf3c77facc9ee24a6639b1d313164ad5d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/compara/releases/download/v0.10.0/compara-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7ad37b6c1ce6c0a76a4851a1c121e52b2c2d947472aac104787d560dac1865c3"
    end
    on_arm do
      url "https://github.com/andrey-usa/compara/releases/download/v0.10.0/compara-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "59d056dfce75b05b7fb23d14bfd540181caf571f0eda201b587480f204906a5d"
    end
  end

  def install
    bin.install "compara"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/compara --version")
  end
end
