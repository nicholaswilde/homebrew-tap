# typed: false
# frozen_string_literal: true

class Relwatch < Formula
  desc "🔭 Declarative, concurrent Rust CLI for tracking installed vs upstream release versions 📦"
  homepage "https://nicholaswilde.io/relwatch/"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.2/relwatch-0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "ddf2d332a4d131326aaf643e2b3f045bcec61cced0da86218242563f075d6152"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.2/relwatch-0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "675841c5b82de23d6dde3b146db4b02c0bbbeebca8fb6766d97278a621ef4618"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.2/relwatch-0.1.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0fe36f3354c49197a6bae3e7379ac5ab34bc0038d467ce171b2ded3b2cb58738"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.2/relwatch-0.1.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "abbfedcf80c5e1d76a8967224e8aafaf9103a055531fd5fc49ffb14a85b6d78e"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.2/relwatch-0.1.2-arm-unknown-linux-musleabi.tar.gz"
        sha256 "c25ad4d70904c757cbdb8841781ba2a4fb249f97d21b9ad5a0463b79a9a8bbfe"
      else
        url "https://github.com/nicholaswilde/relwatch/releases/download/v0.1.2/relwatch-0.1.2-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "5795583615c54c207f90bd9f20d1a8f9355a9b2a6c7c6b9597c34389682369f2"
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
