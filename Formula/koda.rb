class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.8.4"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.8.4/koda-aarch64-apple-darwin.tar.gz"
    sha256 "9efd5733c227984f96217fe0f4db996c8c1fbbe034d92015ea36f55dc2a39435"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.8.4/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f1139b837c0d5a01db4fac37071eee79ec26341de1bb3a5602b5f21b32b37cb9"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.8.4/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a072b31556a572675ddb3b0f014d0766a3d1653a5795adcee2be4a3e52bbe168"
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
