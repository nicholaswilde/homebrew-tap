# typed: false
# frozen_string_literal: true

class Pvectl < Formula
  desc "Fast, agent-friendly Rust CLI for Proxmox VE"
  homepage "https://nicholaswilde.io/pvectl/"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.5/pvectl-0.1.5-aarch64-apple-darwin.tar.gz"
      sha256 "9090d3a76a36686ec51d772c6a310feb6a281c0a62ec1d743adfa72530b04edf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.5/pvectl-0.1.5-x86_64-apple-darwin.tar.gz"
      sha256 "805717dd2c4c5ade911dd7ea558b627f211603df82fa852358595cb1791a6c8a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.5/pvectl-0.1.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "aafe39551fe809418e2ccfa90efeaf9166e7e5542eb6c43970a91cb236d4f11a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.5/pvectl-0.1.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9dd61879035ea0ea1811e3321ac35ca89cd248bd873362f74af76c850d0cbc41"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.5/pvectl-0.1.5-arm-unknown-linux-musleabi.tar.gz"
        sha256 "20de4e5ba0865d52df5924385d624d1f5ba416bfaa6bd0a4c98a87771454e6da"
      else
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.5/pvectl-0.1.5-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "dc0274dfd140ffddf685205569eb6d98d0c0b7e035163babefd98cc4f0b469f5"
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
