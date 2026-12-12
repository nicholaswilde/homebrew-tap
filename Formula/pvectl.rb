# typed: false
# frozen_string_literal: true

class Pvectl < Formula
  desc "Fast, agent-friendly Rust CLI for Proxmox VE"
  homepage "https://nicholaswilde.io/pvectl/"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.8/pvectl-0.1.8-aarch64-apple-darwin.tar.gz"
      sha256 "143f4bf881501d2cea627429f8ca2e597276caf696438d15e7fad0c61de006cd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.8/pvectl-0.1.8-x86_64-apple-darwin.tar.gz"
      sha256 "5f14dba8f7ee609b62fc1b81f54c81f393cd4741c6bd7dfcd6a41bb54f5e7c55"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.8/pvectl-0.1.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "720688eb4fafb689dfa909c18e20561ec4652b19a6464ea950a86a765aa0b2bd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.8/pvectl-0.1.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b55bb78985570180e646a8de3f124b44ec25adf8407741844e2b0b0978e5bb37"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.8/pvectl-0.1.8-arm-unknown-linux-musleabi.tar.gz"
        sha256 "3af835fb59b78c1c6bcc2af5ef8731add7d40e822db336813cc9e99d36d4e029"
      else
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.8/pvectl-0.1.8-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "3176bc3f4b4f4d5aaffe66d1db06770d85ddf53a5a6fcf90500b0050d82450ef"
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
