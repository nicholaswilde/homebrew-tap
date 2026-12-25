# typed: false
# frozen_string_literal: true

class Tfa < Formula
  desc "🔐 Fast, lightweight, and secure command-line Two-Factor Authentication (2FA/TOTP/HOTP) generator and manager in Rust 🦀"
  homepage "https://github.com/nicholaswilde/tfa"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholaswilde/tfa/releases/download/v0.1.19/tfa-0.1.19-aarch64-apple-darwin.tar.gz"
      sha256 "faee82d27d46aa26a05213875bdcddc26b9f63fd24069b89c869f8b556583bf8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/tfa/releases/download/v0.1.19/tfa-0.1.19-x86_64-apple-darwin.tar.gz"
      sha256 "4afac74516af4a906734e1e639f24c2d3aa86bcf00c64d5922c7451f740f936d"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nicholaswilde/tfa/releases/download/v0.1.19/tfa-0.1.19-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6bc6c4bb346806562e974c45868fcc54b1829016055d24136cf78be4b294ccde"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nicholaswilde/tfa/releases/download/v0.1.19/tfa-0.1.19-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4d2fc7d205c0809b488abdf62c00bbfe94c327e097c57a66a9019cdb98fa8e98"
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      if Utils.safe_popen_read("uname", "-m").include?("armv6")
        url "https://github.com/nicholaswilde/tfa/releases/download/v0.1.19/tfa-0.1.19-arm-unknown-linux-musleabi.tar.gz"
        sha256 "a1bf6933d275bf8a3356822c3ffe0bbaaf8217449441589502c622c23acf47bb"
      else
        url "https://github.com/nicholaswilde/tfa/releases/download/v0.1.19/tfa-0.1.19-armv7-unknown-linux-musleabihf.tar.gz"
        sha256 "d8cf9bfb4556d0d3c8a580a838204d8733f3c2773706131831c50e05cc8596de"
      end
    end
  end

  def install
    bin.install Dir["**/tfa"].first
  end

  test do
    system "#{bin}/tfa", "--help"
  end
end
