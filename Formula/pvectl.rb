# typed: false
# frozen_string_literal: true

class Pvectl < Formula
  desc "Fast, agent-friendly Rust CLI for Proxmox VE"
  homepage "https://nicholaswilde.io/pvectl/"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.16/pvectl-0.1.16-aarch64-apple-darwin.tar.gz"
      sha256 "d380703f9fecf0b9966b24e2e6658004b03a9046ab3098089ba2b8c58733e8e4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.16/pvectl-0.1.16-x86_64-apple-darwin.tar.gz"
      sha256 "5b766c937f7bdd7787ea5a145389aab12ac9c3c5408f8578f02c89b6601fdff5"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.16/pvectl-0.1.16-aarch64-unknown-linux-musl.tar.gz"
      sha256 "69914325505354f3daf36642cac1b5063e72d6bb8867e9bb520178c71dff2efc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.16/pvectl-0.1.16-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c5604072a61a7718eeb058508fa866e3ac2a7d6964ff6e565d9251dbdbce51e0"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.16/pvectl-0.1.16-arm-unknown-linux-musleabi.tar.gz"
        sha256 "f905a2351ccd609c684a826157ffe2a5a4552b274646f9ba9b6b99099132b9d2"
      else
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.16/pvectl-0.1.16-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "d22cff5af84a18e36cdfcd16e031f67842d9d046a2e5976227f33a072b5410f4"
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
