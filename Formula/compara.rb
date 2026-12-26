class Compara < Formula
  desc "Compare two tables (CSV, NDJSON, Parquet) on a composite key: counts, per-column statistics and a self-contained HTML report."
  homepage "https://andrey-usa.github.io/compara/"
  version "0.11.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/compara/releases/download/v0.11.1/compara-x86_64-apple-darwin.tar.gz"
      sha256 "1ddbe3c22fe14970ae4bab552c65a332f4dbc424f24b0ce0320760769611d321"
    end
    on_arm do
      url "https://github.com/andrey-usa/compara/releases/download/v0.11.1/compara-aarch64-apple-darwin.tar.gz"
      sha256 "9052854bb4676cd81bef69a80454752c4a7e75a381b449e429f4a52dc0f99266"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/compara/releases/download/v0.11.1/compara-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "97cf625041a36aa9e91e8100915acad5c65c9058cfb6795da72d16bf1550c505"
    end
    on_arm do
      url "https://github.com/andrey-usa/compara/releases/download/v0.11.1/compara-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3f74dadff2b4ae2fbd3f4e76239cc31624eae4631af035e66c94475059f44c8e"
    end
  end

  def install
    bin.install "compara"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/compara --version")
  end
end
