# typed: false
# frozen_string_literal: true

class Pvectl < Formula
  desc "Fast, agent-friendly Rust CLI for Proxmox VE"
  homepage "https://nicholaswilde.io/pvectl/"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.15/pvectl-0.1.15-aarch64-apple-darwin.tar.gz"
      sha256 "ca47d9c12f223cc32883b365392babca904c31067bff33a4ecd3b67a2165b7c5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.15/pvectl-0.1.15-x86_64-apple-darwin.tar.gz"
      sha256 "2b124b1d176b11910a730d2bfde102f71151214e59ff1248320eddc4d8f3fb98"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.15/pvectl-0.1.15-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bc81beeab256bd791149dd91055746565567b9a3a0f8a45dacb2346a0bf27568"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.15/pvectl-0.1.15-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7ba8ca48515e9d2bcc1a8bd99398d18aa9000b0c4c02be20d1c21e31ac168816"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.15/pvectl-0.1.15-arm-unknown-linux-musleabi.tar.gz"
        sha256 "a2c1b1597c6dde73d1e03210fae694b6dfd114def4e76bd703a61615fe54d59a"
      else
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.15/pvectl-0.1.15-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "f38f5929de8b9f12873f83724306f448ce94b74815074fe921ec17296c83fa77"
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
