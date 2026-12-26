class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.10.0"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.10.0/koda-aarch64-apple-darwin.tar.gz"
    sha256 "42e33cd8997276a54ca8d2b7b725ced780bc0343cbfb38375f56b82cbc5cbdf0"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.10.0/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5731c1742affda2cc87206078870048fdcafd3280c612e0591ca41f2b7d15a26"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.10.0/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dd75e98ca98c239a643bfe3e51bec974d1d9f452e968ba9b26e869e959be19c4"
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
