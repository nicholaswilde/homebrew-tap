# typed: false
# frozen_string_literal: true

class Pvectl < Formula
  desc "Fast, agent-friendly Rust CLI for Proxmox VE"
  homepage "https://nicholaswilde.io/pvectl/"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.9/pvectl-0.1.9-aarch64-apple-darwin.tar.gz"
      sha256 "68f23646adfa0bcb39dad951e3119222e4f2b70581ced443015c57f315136f74"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.9/pvectl-0.1.9-x86_64-apple-darwin.tar.gz"
      sha256 "ad6faf00cd304c2e0d288bb1e14a9ac72fa7ce5a1a2fe787fa5567768efd6739"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.9/pvectl-0.1.9-aarch64-unknown-linux-musl.tar.gz"
      sha256 "04dabc8eddd2cf970eab526d58353322a794d03e6375796df63b8d40f0d3332c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.9/pvectl-0.1.9-x86_64-unknown-linux-musl.tar.gz"
      sha256 "acd352ab5d2c30987c066723649c682c0c68bf3959f683749dad2d8fb586c94e"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.9/pvectl-0.1.9-arm-unknown-linux-musleabi.tar.gz"
        sha256 "2013d54ea0dbbc95a20a309a02ca0f36f9370ea2da530c6707ab5bc29697527d"
      else
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.9/pvectl-0.1.9-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "6a6b1a93974eeb51cddc60976cfb9fd6108b8d50d4d5e3b461e3c2007c0637a8"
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
