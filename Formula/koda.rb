class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.9.9"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.9.9/koda-aarch64-apple-darwin.tar.gz"
    sha256 "7f3c2621d345c19f6af9e09a8769c1d6285068ac1f0a85fa07a8b13384946430"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.9.9/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2cdab5d53c230ab847ebedf7fbd436cb917bc6636f93e5925a9a8d9a725d0fe6"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.9.9/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "83754ec8430f75426a957a409b657e9ab09fb85178fff86d815827a7f7044ef2"
    end
  end

  def install
    bin.install "koda", "koda-logs"
    # The desktop app (Apple Silicon), zipped so Homebrew leaves
    # its signature alone; `koda app` unzips it into ~/Applications.
    (share/"koda").install "Koda.app.zip" if OS.mac? && File.exist?("Koda.app.zip")
  end

  def caveats
    return unless OS.mac?

    <<~EOS
      Open the desktop app with `koda app`: it puts Koda.app in
      ~/Applications, and updates it after each upgrade.
    EOS
  end

  test do
    assert_match "koda", shell_output("#{bin}/koda --version")
  end
end
