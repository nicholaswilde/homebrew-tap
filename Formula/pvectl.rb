# typed: false
# frozen_string_literal: true

class Pvectl < Formula
  desc "Fast, agent-friendly Rust CLI for Proxmox VE"
  homepage "https://nicholaswilde.io/pvectl/"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.7/pvectl-0.1.7-aarch64-apple-darwin.tar.gz"
      sha256 "434a9fa116adbb35e45dae270808bae7995a22c106c5d6c281e1c57ce8e35aa2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.7/pvectl-0.1.7-x86_64-apple-darwin.tar.gz"
      sha256 "b87b3031b6ae3e89ee0bea50cface648150cd4579f729b86886d73553add0fa2"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.7/pvectl-0.1.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "94eb902dbfb4b7bec9500d5a2d6fd4b571d63d6f89918c6bd8c6ce40f3fe98e3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.7/pvectl-0.1.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a9ec8752f5394e51cb95ee2e1d192129dd41a895b12c5fbd9cb41e0c5c9e077f"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.7/pvectl-0.1.7-arm-unknown-linux-musleabi.tar.gz"
        sha256 "5ac398b1ce0acde378d0577f8a5f99d6ad4edaefe6739ad4c5db1d2df9d5f5f8"
      else
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.7/pvectl-0.1.7-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "d6ca747eb84ca2525341b976bc0f116b259c891936df02dc5ba6b74267a2d9d6"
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
