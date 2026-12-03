# typed: false
# frozen_string_literal: true

class Relwatch < Formula
  desc "🔭 Declarative, concurrent Rust CLI for tracking installed vs upstream release versions 📦"
  homepage "https://nicholaswilde.io/relwatch/"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.3/relwatch-0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "30fbb4dcae8f68d9a6c5f084aaf1206ac4137e24461a720278f6e47ee1294b84"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.3/relwatch-0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "a0beb8ed254a172f83a4147acf653b5a3f86c9d7918e14c04fc5f237117cac9c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.3/relwatch-0.1.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3101876d82654da0271593945e924a8c947a981cb4002da4590d7e9c94fc9cc3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.3/relwatch-0.1.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "67209c0cb46ad04ad8e0eb5614502c215b3b09ef9aaaf700e1668156bc149968"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.3/relwatch-0.1.3-arm-unknown-linux-musleabi.tar.gz"
        sha256 "ad48b4207f2b4b1d85f126f58251bf36462f9cf5d584a7892a8c541d9ffb08f3"
      else
        url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.3/relwatch-0.1.3-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "6a724d196cbc006c3c1facb96a6ab8faa3a38ff16f4a40c4f769fb6532834bee"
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
