class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.9.8"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.9.8/koda-aarch64-apple-darwin.tar.gz"
    sha256 "371237a8ad3106ff8cb98d4bfb04dadafa2672550feb2bc70474431b119e4b34"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.9.8/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "019b77a7c2e0074b53f38e1dd5eeab26b63b3d15c36b667f835abe93b73aed67"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.9.8/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a90678287fdf3199016bf9ff4fded63d015e36dbb5cdc77e4c2f8909cedaee49"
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
