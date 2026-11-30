class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.8.5"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.8.5/koda-aarch64-apple-darwin.tar.gz"
    sha256 "8005cfe6497342877a1f6fbfad3a8be97dbaa27b8581132870dcf1a4f7fdb67b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.8.5/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "47bffc7f85e07069f759d638825b84f4a1ad782a9826c69700723723710a9e98"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.8.5/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "964eb50d569474eb9fc7619e5a1d056669aff586b276ab92b246ac52e7c0577a"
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
