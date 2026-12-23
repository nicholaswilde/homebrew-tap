# typed: false
# frozen_string_literal: true

class Pvectl < Formula
  desc "Fast, agent-friendly Rust CLI for Proxmox VE"
  homepage "https://nicholaswilde.io/pvectl/"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.17/pvectl-0.1.17-aarch64-apple-darwin.tar.gz"
      sha256 "069916732a36edbcc47914ed892081cb74eb870088a5a678f7d22438df8134a6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.17/pvectl-0.1.17-x86_64-apple-darwin.tar.gz"
      sha256 "0c211f078751323434c65fe66e1201809ecebaf5c7a1880976a7d58e497b6236"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.17/pvectl-0.1.17-aarch64-unknown-linux-musl.tar.gz"
      sha256 "66629861b67d4e751ac42bb4b090a331aea7f535265935ce793b5392deebc9e8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.17/pvectl-0.1.17-x86_64-unknown-linux-musl.tar.gz"
      sha256 "128b0529e6ae5f7356802851c90ad793c9a689f52f0f1023b9986a1df3f47f33"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.17/pvectl-0.1.17-arm-unknown-linux-musleabi.tar.gz"
        sha256 "82c487793a3bb07e97c5536fd08bb7415cb31a5dcbe1781a2241326e579dd813"
      else
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.17/pvectl-0.1.17-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "4ffae16954111da522aa8ba9b8b3a78698c3957fb0f51f6fecd306f3c4401c6a"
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
