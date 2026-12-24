# typed: false
# frozen_string_literal: true

class Pvectl < Formula
  desc "Fast, agent-friendly Rust CLI for Proxmox VE"
  homepage "https://nicholaswilde.io/pvectl/"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.19/pvectl-0.1.19-aarch64-apple-darwin.tar.gz"
      sha256 "550d23f11bdb0d09380058f9b8584fc287f2dbb19807dc8d809cabfcd1837bcc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.19/pvectl-0.1.19-x86_64-apple-darwin.tar.gz"
      sha256 "b751b4734b2f578229a634731d4401254496fe1d74ba72b9279966038bb04d54"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.19/pvectl-0.1.19-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0c87219b1dc1b47a4d14fb89cb7f3f97da9e000fc1617fd5f7ec37cbc26cb33c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.19/pvectl-0.1.19-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eac5938f58cd485a36fa3cbff9b1ac4aa9824d03a0bf634542cff029180562f0"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.19/pvectl-0.1.19-arm-unknown-linux-musleabi.tar.gz"
        sha256 "ea3ed257d159e0ed89148d233bc5f4c0e88ca7890cd9ee1157a3573b1c75a76c"
      else
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.19/pvectl-0.1.19-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "16866725b565fae5ccccb4301dca9c3fdafcfddccded044de6acd10bbc1acc1d"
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
