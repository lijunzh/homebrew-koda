class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.9.14"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.9.14/koda-aarch64-apple-darwin.tar.gz"
    sha256 "b4493398b01832612adfff52d37b6e96ae524c3d73b5483ba7867a3f6f8fd030"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.9.14/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2bc556e71845899de1550d3e6fde49ba979f1a5588b1019f3a8cf618272bf3a0"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.9.14/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a34b38f6b6e24f6448152a7cf22a4de70b76f0dbce30c101e1ad431a9df9f720"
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
