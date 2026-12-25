class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.9.7"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.9.7/koda-aarch64-apple-darwin.tar.gz"
    sha256 "8373b08251c4a512eddab7fde0bd937fa90634673f0d83488337b22e4214c79c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.9.7/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "276e7ee887ea4d42b139bbd1f9fd17e938f0c26c8b19aad421bf4fac4b4dd1f4"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.9.7/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cefb4f0d9d986d5518dd3028f1590dd66b41803815bd48cceebd9f5b1f307d67"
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
