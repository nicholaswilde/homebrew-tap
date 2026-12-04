# typed: false
# frozen_string_literal: true

class Relwatch < Formula
  desc "🔭 Declarative, concurrent Rust CLI for tracking installed vs upstream release versions 📦"
  homepage "https://nicholaswilde.io/relwatch/"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.4/relwatch-0.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "854d3907a65339927196094bd5d6e02e80f2abcf1517ffec71001eb1857b67d1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.4/relwatch-0.1.4-x86_64-apple-darwin.tar.gz"
      sha256 "1f846c33f1a37620336b6e7ce7d082076fefbe8e7d11c338d62ab938b5787abe"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.4/relwatch-0.1.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "df70449ae3feddb5ca9df6b4a3b0ae1921ce1f0d9225aa61ff347af7784aded3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.4/relwatch-0.1.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "de921193942eb8b74e4d20f95b3b05f4bbb8ac5a60c2ba7f303cb57b8676f032"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.4/relwatch-0.1.4-arm-unknown-linux-musleabi.tar.gz"
        sha256 "028d05d6795cb0fe5525a2b7852e10759ed611d79e35ab685137c03db9c46946"
      else
        url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.4/relwatch-0.1.4-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "1d6f18469f195ef8d1aeedfa79700a053c33c7c2775c075d47671dc9c594252f"
      end
    end
  end

  def install
    bin.install Dir["**/relwatch"].first
  end

  test do
    system "#{bin}/relwatch", "--help"
  end
end
