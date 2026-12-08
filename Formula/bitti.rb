class Bitti < Formula
  desc "Plain-text web tests that run on real Chrome through navigera: one native binary, no Node."
  homepage "https://andrey-usa.github.io/bitti/"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.6.0/bitti-x86_64-apple-darwin.tar.gz"
      sha256 "47b2f24cbc0c20858e0b51610655356b10c01e5ba7c524187d4fcf3790884ea9"
    end
    on_arm do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.6.0/bitti-aarch64-apple-darwin.tar.gz"
      sha256 "c367f4e1cba1422b2662e3d76235ec3e9132b065bc3ee31eaaeceb361e1101df"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.6.0/bitti-x86_64-unknown-linux-musl.tar.gz"
      sha256 "be4eebc0bae7876980969c05bc75812933671ec611795090022aadd172352978"
    end
    on_arm do
      url "https://github.com/andrey-usa/bitti/releases/download/v0.6.0/bitti-aarch64-unknown-linux-musl.tar.gz"
      sha256 "531b557799e0adeeee1bd8915095770465b7029ddcb23a80cbdb8989c0ff5c93"
    end
  end

  def install
    bin.install "bitti"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitti --version")
  end
end
