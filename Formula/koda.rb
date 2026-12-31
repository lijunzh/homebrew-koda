class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.10.8"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.10.8/koda-aarch64-apple-darwin.tar.gz"
    sha256 "72d8dd0304e3f2b422cd31121ef6670de10656e785333d8a6ff2a0202b8865d9"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.10.8/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6b32b2c2f6a8461dffe0d9cc65615a7ee9ad17efecb316ad6d06759e4bc6d314"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.10.8/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c9027c0a09cf97e7608f52fdf715f9a71b51880ac703439469c7b885bc535b2"
    end
  end

  def install
    bin.install "koda", "koda-logs"
    # Koda's server starts it from beside `koda`, for dictation in the app.
    bin.install "koda-dictation" if OS.mac?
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
