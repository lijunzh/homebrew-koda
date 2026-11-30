class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.8.6"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.8.6/koda-aarch64-apple-darwin.tar.gz"
    sha256 "f3037d10786fd9aa9526c18a58b1b8659d69cd43d11fc8b67982ffd6387c032e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.8.6/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "763a2472f127a257455f87e06847d1cc2633480d3866c020f9d9fcd9084ab0b4"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.8.6/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "adf503ebcd6ee1ca85fb7fed43682a73cfe28c7e3c90a509345cda4e6b270327"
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
