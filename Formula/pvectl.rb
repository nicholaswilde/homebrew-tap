# typed: false
# frozen_string_literal: true

class Pvectl < Formula
  desc "Fast, agent-friendly Rust CLI for Proxmox VE"
  homepage "https://nicholaswilde.io/pvectl/"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.18/pvectl-0.1.18-aarch64-apple-darwin.tar.gz"
      sha256 "c2f0ef308d2c00c1a99b5761eda5ba9a94c2a70fb90ea0c144986ac72141c01a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.18/pvectl-0.1.18-x86_64-apple-darwin.tar.gz"
      sha256 "ff6f58264ee3ad91032c7f59b7d3f5ed874e5312b8a8caebd648bdf93b7dd507"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.18/pvectl-0.1.18-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b28d89ec15fda1c7fd9c4399e7fa72937995b0cfcf416194763ecf1fb92b42a8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.18/pvectl-0.1.18-x86_64-unknown-linux-musl.tar.gz"
      sha256 "137c9710c2701d97de25e7f797ff33b4322fed4e1f951b6b0687b2b0f6f3a709"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.18/pvectl-0.1.18-arm-unknown-linux-musleabi.tar.gz"
        sha256 "7a50d4ec195a9bac2be32606a92b7e73d4b9eec66cb0653e821465fcccbf92a2"
      else
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.18/pvectl-0.1.18-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "b14a6c8c96ca4f98549e3eeb1c9c5134890ef3348d5e267b6e3ab7776cd5c30b"
      end
    end
  end

  def install
    bin.install Dir["**/pvectl"].first
  end

  test do
    system "#{bin}/pvectl", "--help"
  end
end
