class Compara < Formula
  desc "Compare two tables (CSV, NDJSON, Parquet) on a composite key: counts, per-column statistics and a self-contained HTML report."
  homepage "https://andrey-usa.github.io/compara/"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/compara/releases/download/v0.12.0/compara-x86_64-apple-darwin.tar.gz"
      sha256 "d7f9c4f2ae7a785527bccac933894a407c4f5759cce69fc0c15cc00a8017e62b"
    end
    on_arm do
      url "https://github.com/andrey-usa/compara/releases/download/v0.12.0/compara-aarch64-apple-darwin.tar.gz"
      sha256 "d57f6c8cd72fb0994da26eb02b6a113d8b986672d7687a46768f23e1a492cd91"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/compara/releases/download/v0.12.0/compara-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "68351b27aaefabad643cfe3dd42f6f21b093f9fcabdb8414051352935fc7347e"
    end
    on_arm do
      url "https://github.com/andrey-usa/compara/releases/download/v0.12.0/compara-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9e5f7b0fddd6e52a87a6b37eb95ccce41a945f74da3a07f34e47ae9448ff5089"
    end
  end

  def install
    bin.install "compara"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/compara --version")
  end
end
