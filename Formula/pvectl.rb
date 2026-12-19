# typed: false
# frozen_string_literal: true

class Pvectl < Formula
  desc "Fast, agent-friendly Rust CLI for Proxmox VE"
  homepage "https://nicholaswilde.io/pvectl/"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.10/pvectl-0.1.10-aarch64-apple-darwin.tar.gz"
      sha256 "7ba0b2e4d948907b128f433c6cdaafb1e0a12421174d1464e715f97205465fc7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.10/pvectl-0.1.10-x86_64-apple-darwin.tar.gz"
      sha256 "4ef73ec4a8290903f18d5952b024d2a4f9008d38029d8f152e918afd27ed006a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.10/pvectl-0.1.10-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c7284679e9291fa3251cd72520efe00ed03b794c6b77fb5f652e480c87d68184"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.10/pvectl-0.1.10-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6603175181ba6557d0c9e91943dcf7d8e777679b449bc1f885c117511a83c851"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.10/pvectl-0.1.10-arm-unknown-linux-musleabi.tar.gz"
        sha256 "2fc8a1966831ce121f6af670b1c612831e7bb8071022f1c4f14dddf35ff495e0"
      else
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.10/pvectl-0.1.10-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "4f3759d4ea12cfb23b931946c95fde1277e0eacd27e11ce07e867dca444ee64d"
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
