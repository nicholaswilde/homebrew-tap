# typed: false
# frozen_string_literal: true

class Pvectl < Formula
  desc "Fast, agent-friendly Rust CLI for Proxmox VE"
  homepage "https://nicholaswilde.io/pvectl/"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.1/pvectl-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "12908c4c7a083d88ae2835246812fd630659b7c138497aec71607be81057b88f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.1/pvectl-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "50af88d91318319ffca018ba090e1c07dd3c2ffe14c42957f54f679bba1c65b6"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.1/pvectl-0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e79536986d4396a58b959666847b1b401033574580a51238c70de580ae703e82"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.1/pvectl-0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a7fca48cd83764fabb3bd5ae49b4ee9146e2c927466baf79f9c4b04e778aa93c"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.1/pvectl-0.1.1-arm-unknown-linux-musleabi.tar.gz"
        sha256 "9ca89797e5e7d9da6a4bf0a24c73c33bed0f908013a7b4f9de796867e96974b6"
      else
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.1/pvectl-0.1.1-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "72fc1e30036b8896de28356f0e3503c90d5ef9c63ac7d5ea69df767d0487f52f"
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
