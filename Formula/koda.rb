class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.9.5"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.9.5/koda-aarch64-apple-darwin.tar.gz"
    sha256 "3068d9658c92f3a133d406c69d7c8017deb6548ec08df4f4c12a6db4c3269c2f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.9.5/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "98054e154336c0b414eb69b9a5e9141e94b575a65b85d09e6fb135e92baa011d"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.9.5/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bd7bb20096836afbab4f4fbdc9b0f13e984ab52dcb3e56a49dd23a0631ad9de8"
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
