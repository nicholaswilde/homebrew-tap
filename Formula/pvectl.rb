# typed: false
# frozen_string_literal: true

class Pvectl < Formula
  desc "Fast, agent-friendly Rust CLI for Proxmox VE"
  homepage "https://nicholaswilde.io/pvectl/"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.13/pvectl-0.1.13-aarch64-apple-darwin.tar.gz"
      sha256 "86ed7ce8958c667a822218382ce3295f489ec6925400e71e71ebebbe33e446c2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.13/pvectl-0.1.13-x86_64-apple-darwin.tar.gz"
      sha256 "06ba153807abd8dbf00612e4f154ad1140f0a50284d742eb7e2012e9612ab83d"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.13/pvectl-0.1.13-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b61a9289a2fa8c9a899acacdb6733b7e1479e53b6eb19c22544d28d63bf6fd6a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.13/pvectl-0.1.13-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b1cf402cae23dc99124b3b543cc940f4981a3c51e3aa5eb2f2c0990c173f6c09"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.13/pvectl-0.1.13-arm-unknown-linux-musleabi.tar.gz"
        sha256 "c5fa368b6b429b6ad0a45654dadcd044c9ecb01b0568dc612c67c7f143497b3e"
      else
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.13/pvectl-0.1.13-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "d579a5d812588b025f74728d756cb7337de822518673459a08fbb3a5a68183e5"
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
