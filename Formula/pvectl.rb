# typed: false
# frozen_string_literal: true

class Pvectl < Formula
  desc "Fast, agent-friendly Rust CLI for Proxmox VE"
  homepage "https://nicholaswilde.io/pvectl/"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.14/pvectl-0.1.14-aarch64-apple-darwin.tar.gz"
      sha256 "cbf081cf6ce3fe8b4d7ee2fba62e82a5b149a9aa070218026ac175b55dc8bd79"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.14/pvectl-0.1.14-x86_64-apple-darwin.tar.gz"
      sha256 "6d315e57e0aed1e263f30b727388648dc826a979289c2829553e9b021239134c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.14/pvectl-0.1.14-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7954c572bb34f2d7f025bd0499601c2be39829901cc494e928946b89d47ba911"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.14/pvectl-0.1.14-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4420a43b5a444fdb07816eb726edc8c23bf24f2951ca4eff38a3b8ea1e526570"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.14/pvectl-0.1.14-arm-unknown-linux-musleabi.tar.gz"
        sha256 "aeae619581fdb2be24844e5cbbc8955c4c103e5a41f011d442bf8e5fab67af5e"
      else
        url "https://github.com/nicholaswilde/pvectl/releases/download/v0.1.14/pvectl-0.1.14-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "c21d95fe008ed8bdece65a52d273f9c8f70b171d562402ea1221ad7316cd8f2b"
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
