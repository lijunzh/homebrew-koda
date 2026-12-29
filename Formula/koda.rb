class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.10.7"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.10.7/koda-aarch64-apple-darwin.tar.gz"
    sha256 "24f83d29f518970adeaaf9725dab62a021efde390d919879e0b3562248ea4800"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.10.7/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cf614c44777cf1258330ee7de13ea7154599ac02b0ba2049a6fcfd8a5396ce4b"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.10.7/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "38b99c04dd4ad90b6c6e26fc86ef78a905ef01ba8b117f061a9a8c71caaf5d14"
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
