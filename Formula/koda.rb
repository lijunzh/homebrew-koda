class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.8.8"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.8.8/koda-aarch64-apple-darwin.tar.gz"
    sha256 "8dd48960e33d4c0ee16ff8070b557b7bcdd8b56e5dd07abcb5064f9aba43537e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.8.8/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0ea478906221b27d1a0e8d48b011e3b97d5f06f8ef70e0f676a1e15f85fe058e"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.8.8/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5216d05d9190d7fd0d949c912412bf676b5b2932c925ab7d48bab5652698b6a4"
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
