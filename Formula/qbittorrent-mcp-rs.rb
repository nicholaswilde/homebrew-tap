# typed: false
# frozen_string_literal: true

class QbittorrentMcpRs < Formula
  desc "🧲 A qBittorrent MCP server written in Rust 🤖"
  homepage "https://github.com/nicholaswilde/qbittorrent-mcp-rs"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/qbittorrent-mcp-rs/releases/download/v0.3.11/qbittorrent-mcp-rs-0.3.11-aarch64-apple-darwin.tar.gz"
      sha256 "5b09d15e999117e1a48ba69ffa79cf44cf31c4ef9ef683868bda3ab9b2fa761b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/qbittorrent-mcp-rs/releases/download/v0.3.11/qbittorrent-mcp-rs-0.3.11-x86_64-apple-darwin.tar.gz"
      sha256 "75d2b73e2d9f6319e311706c220f816652628537a045f632f534b6fdb53cdfd3"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/qbittorrent-mcp-rs/releases/download/v0.3.11/qbittorrent-mcp-rs-0.3.11-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fa3da9bfec999dfde5c22e0421882dce7a4a0b2b6571014992f9f8c391eaac60"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/qbittorrent-mcp-rs/releases/download/v0.3.11/qbittorrent-mcp-rs-0.3.11-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1cef669c6bac2cdec55a103f35d9c096ad55980240ee1f1d0e383c99f43aa2bb"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/qbittorrent-mcp-rs/releases/download/v0.3.11/qbittorrent-mcp-rs-0.3.11-arm-unknown-linux-gnueabihf.tar.gz"
        sha256 "7ced852ece2c299d3f330cd2c8a84a46618a25f8d86cb5c15ad79eacd6f5b21a"
      else
        url "https://github.com/nicholaswilde/qbittorrent-mcp-rs/releases/download/v0.3.11/qbittorrent-mcp-rs-0.3.11-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "63abda0c05be0a986d60110f9149a12affefd6405a255c3d3c309762c8659eae"
      end
    end
  end

  def install
    bin.install Dir["**/qbittorrent-mcp-rs"].first
  end

  test do
    system "#{bin}/qbittorrent-mcp-rs", "--help"
  end
end
