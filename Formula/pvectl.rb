# typed: false
# frozen_string_literal: true

class Pvectl < Formula
  desc "Fast, agent-friendly Rust CLI for Proxmox VE"
  homepage "https://nicholaswilde.io/pvectl/"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.2/pvectl-0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "973a8eb02ad6174b022fad6b37a4a5d5594d78b15fde699b027f35ea4aa01369"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.2/pvectl-0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "5c5b55be78d79a034f83977760146cf0b18acaa6993e56f7b4275bc37731efb6"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.2/pvectl-0.1.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7fbbe6ad723e8496d5a4c9f31d01408df0c35e81316de621cec3e96392c7970e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.2/pvectl-0.1.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "026a8b03bbc12b0b463fdbae1af224e48232e8bf7d04e56a539b4ec3cf0c350d"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.2/pvectl-0.1.2-arm-unknown-linux-musleabi.tar.gz"
        sha256 "b9e7ed78d4fb6d70ff959b48ad5dc150285e1315d54cfa17499e6cacb47f5fc7"
      else
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.2/pvectl-0.1.2-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "bc537a1a5d923474c7e524b4bf67bd3feb4ed535d54aaa6d80b6306f29437b1d"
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
