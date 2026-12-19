# typed: false
# frozen_string_literal: true

class Pvectl < Formula
  desc "Fast, agent-friendly Rust CLI for Proxmox VE"
  homepage "https://nicholaswilde.io/pvectl/"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.11/pvectl-0.1.11-aarch64-apple-darwin.tar.gz"
      sha256 "9058b76fdf5944bbaec06601b87b0fb30a72eba32a750edb9dfaa4467de51602"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.11/pvectl-0.1.11-x86_64-apple-darwin.tar.gz"
      sha256 "9f6f2789ecae9c5c1708d83716af2c6d19ed4eddd06b760b414306f34c3086a7"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.11/pvectl-0.1.11-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6158ee551b396037feaedbf540f47b6faa49d3833cc6ab99c36ac0040fc20db6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.11/pvectl-0.1.11-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ab7e5a16ae4157f88bb3f87228df35dee1c1894bf2b015ac49da62ccd8c8d33b"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.11/pvectl-0.1.11-arm-unknown-linux-musleabi.tar.gz"
        sha256 "96312c61de2690bc240ed3b76a8aa7d32d445874bcd26474ea93573d9103400d"
      else
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.11/pvectl-0.1.11-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "e1f617d9e971cd54483086ee2af56a8e2ac168f50d6a237472f211f2331da53e"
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
