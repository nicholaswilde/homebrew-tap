# typed: false
# frozen_string_literal: true

class AdguardhomeMcpRs < Formula
  desc "🛡️ A Rust implementation of an AdGuard Home MCP (Model Context Protocol) server 🤖"
  homepage "https://github.com/nicholaswilde/adguardhome-mcp-rs"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/adguardhome-mcp-rs/releases/download/v0.1.17/adguardhome-mcp-rs-0.1.17-aarch64-apple-darwin.tar.gz"
      sha256 "fe619f25bbf588148ab5bd0d0a0e0d57787c48b1a67ba30d6327d4d80715fc53"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/adguardhome-mcp-rs/releases/download/v0.1.17/adguardhome-mcp-rs-0.1.17-x86_64-apple-darwin.tar.gz"
      sha256 "99564f553732d83706a97c1398534e15222ebba4d9f4736c4d4fee80142fbc3c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/adguardhome-mcp-rs/releases/download/v0.1.17/adguardhome-mcp-rs-0.1.17-aarch64-unknown-linux-musl.tar.gz"
      sha256 "85b5af0fe07b87ecf6e4fa1a2c1770209768326db9677958a3aaa622961b02f1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/adguardhome-mcp-rs/releases/download/v0.1.17/adguardhome-mcp-rs-0.1.17-x86_64-unknown-linux-musl.tar.gz"
      sha256 "09ba8270fdcfbf420b209c3f5c39f130ad5e7cb497f0e5fe0c8967a5ee23de2e"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/adguardhome-mcp-rs/releases/download/v0.1.17/adguardhome-mcp-rs-0.1.17-arm-unknown-linux-gnueabihf.tar.gz"
      sha256 "1bd6c36912714f8afae0eb88029a7d29d2d69d3195745662efa301d0ad6bedc9"
    end
  end

  def install
    bin.install Dir["**/adguardhome-mcp-rs"].first
  end

  test do
    system "#{bin}/adguardhome-mcp-rs", "--help"
  end
end
