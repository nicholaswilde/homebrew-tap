# typed: false
# frozen_string_literal: true

class Pvectl < Formula
  desc "Fast, agent-friendly Rust CLI for Proxmox VE"
  homepage "https://nicholaswilde.io/pvectl/"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.12/pvectl-0.1.12-aarch64-apple-darwin.tar.gz"
      sha256 "b166c7758d63b183bf5d1a56fb212fcfee52b6a95d824b8ebbbf65f7d862aed2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.12/pvectl-0.1.12-x86_64-apple-darwin.tar.gz"
      sha256 "cd200066830d380161a012c3b38c52ae8baecbe2e43cf79a58ff2c096198e662"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.12/pvectl-0.1.12-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3bb9f498bf9738793dafacbee1065b0156798b390050ad11271d3a8cf5e6a90b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.12/pvectl-0.1.12-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f9fc928d39459bb2ae00018bece45b474a6989c84c315b43810e8ab903d5e730"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.12/pvectl-0.1.12-arm-unknown-linux-musleabi.tar.gz"
        sha256 "4039b26989b58211a8abd904fd15417c0d1513834909449df082d9366b115ab0"
      else
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.12/pvectl-0.1.12-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "871d6d76ff85c4f53ce621fd3e13b7971bedd1a1839f58746274f6f6f0837cc0"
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
