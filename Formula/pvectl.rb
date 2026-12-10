# typed: false
# frozen_string_literal: true

class Pvectl < Formula
  desc "Fast, agent-friendly Rust CLI for Proxmox VE"
  homepage "https://nicholaswilde.io/pvectl/"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.6/pvectl-0.1.6-aarch64-apple-darwin.tar.gz"
      sha256 "19185693855b17fb6e2ef42915e668402ce6e176f88ee1e517e7bdbfc1a6a14a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.6/pvectl-0.1.6-x86_64-apple-darwin.tar.gz"
      sha256 "4bfd2a34aed0157f1b264b632bfb77826c7c397fb93a839712a4505ebb355fea"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.6/pvectl-0.1.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f576f21e778f30d4d60da0fe8897762eea031ab9c7af22cf39fe94447a9c553e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.6/pvectl-0.1.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2cc63d6756d40c7f5fcf6ed940d4b8c678d85007fad5d861780eee8061d8b3a4"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.6/pvectl-0.1.6-arm-unknown-linux-musleabi.tar.gz"
        sha256 "05ccd157bb444677061a4d50e3c7ad181c514ac8c6899aeee5396070402067bf"
      else
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.6/pvectl-0.1.6-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "1c639ca17c424aa18e03a637280984e2b1f476a87cc8ad7ea0fbf5f8ab52b23b"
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
