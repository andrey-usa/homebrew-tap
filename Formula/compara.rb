class Compara < Formula
  desc "Compare two tables (CSV, NDJSON, Parquet) on a composite key: counts, per-column statistics and a self-contained HTML report."
  homepage "https://andrey-usa.github.io/compara/"
  version "0.9.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/compara/releases/download/v0.9.1/compara-x86_64-apple-darwin.tar.gz"
      sha256 "e97ae4b4054e444265415deaf541f1193a3716ec0fb58bf64b5be76874415850"
    end
    on_arm do
      url "https://github.com/andrey-usa/compara/releases/download/v0.9.1/compara-aarch64-apple-darwin.tar.gz"
      sha256 "195c698648e6fc9ed0bd2fd82158ab7ce5b892e5b6dbf6ebeade82f4178f8ced"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/compara/releases/download/v0.9.1/compara-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "57b2b39f23cdec1b54f800221b74eccae949831251bfa7634252ee71a59615bd"
    end
    on_arm do
      url "https://github.com/andrey-usa/compara/releases/download/v0.9.1/compara-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "08ebf8ed8a8a01636da862bf4d775d26b5b45a8a34534d0d314d239be76c80bf"
    end
  end

  def install
    bin.install "compara"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/compara --version")
  end
end
