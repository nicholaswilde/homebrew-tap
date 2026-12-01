# typed: false
# frozen_string_literal: true

class Relwatch < Formula
  desc "🔭 Declarative, concurrent Rust CLI for tracking installed vs upstream release versions 📦"
  homepage "https://nicholaswilde.io/relwatch/"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.1/relwatch-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "099817ff18a3015da2ea8a02d3dfd381716a33d8454b21a86323d522903c594d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.1/relwatch-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "912a03120010b52eb9f9a9368e6002e5d5311d8e33b61482f1d146ce6340e424"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.1/relwatch-0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cde009a8d908bad7bc0e3c504e3eae782d11299834f9ea3a400323575b8e24d7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.1/relwatch-0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f316232208ebd3b84c68664c114c29728326319642dfba2740dbdfed7ee90471"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.1/relwatch-0.1.1-arm-unknown-linux-musleabi.tar.gz"
        sha256 "ea1de69eb43da138abf890be60d39c70eac1e23422a0516aaa60d16fe9981d80"
      else
        url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.1/relwatch-0.1.1-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "6eeda6f5479392b3a0986a22df7ae887d20227697abf4c24217c3f78113eabae"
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
