# typed: false
# frozen_string_literal: true

class Pvectl < Formula
  desc "Fast, agent-friendly Rust CLI for Proxmox VE"
  homepage "https://nicholaswilde.io/pvectl/"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.3/pvectl-0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "a2453e773d468521f07912d0e1ced4706b6df51ddae61d1531bbb787f6b8ef8c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.3/pvectl-0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "2ae001f65b1a22caad6b5ee81ce1adfc719fcf1eb773784c4c94e2bd2a1e2f84"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.3/pvectl-0.1.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "33b35b135e3520b58e38c6c50796c0b7c2a6d3d481a79c2af91a627ceb4cee5d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.3/pvectl-0.1.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "00691706dc0eb71fd32be19b4582bfc344de98ea363666415374d36ad595fd15"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.3/pvectl-0.1.3-arm-unknown-linux-musleabi.tar.gz"
        sha256 "78f7c905640a3d98a3c93ce499a9a82bb85f03b8ed6a000ef3ae7b78df34550d"
      else
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.3/pvectl-0.1.3-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "a8f4950ecf1158d9a7530be888e64486ed73fad2a95ca14cb2975e624343e739"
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
