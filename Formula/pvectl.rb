# typed: false
# frozen_string_literal: true

class Pvectl < Formula
  desc "Fast, agent-friendly Rust CLI for Proxmox VE"
  homepage "https://nicholaswilde.io/pvectl/"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.4/pvectl-0.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "7b8871378dcf4c93e33f4450b4552d9acec73412544e9b13eb2242094d6f03f6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.4/pvectl-0.1.4-x86_64-apple-darwin.tar.gz"
      sha256 "d5e0ebd07cead275548ebcee3f02725f2e542d4c2f6a4be94f9fed6f2f70e131"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.4/pvectl-0.1.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8bc828d23183c025e3aeccfd00a62421be5580eb1016af93cb4457edf537a725"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.4/pvectl-0.1.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "46b823bcbaf0979d07faf6b295005e94d35b078dd8844bc429805b968d66cd6d"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.4/pvectl-0.1.4-arm-unknown-linux-musleabi.tar.gz"
        sha256 "db933ba3b7dad60dc2a95d4d8560f9a817c21cf313a7d53b34723f00e27e0360"
      else
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.4/pvectl-0.1.4-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "dcf6c99f96ee8b7cd3d548c31616ad4ef83dc0873b8b5b9486a13400be883fcf"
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
