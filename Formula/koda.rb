class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.9.3"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.9.3/koda-aarch64-apple-darwin.tar.gz"
    sha256 "be73262d2e8bdf9b6115e9a79bf2c901fa5faae7bc55ddb18ca384f883a5bc81"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.9.3/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4e16e25ac9ddb81c3e3c4ea1def845e9472e000b2dffc31232a921b3b6430768"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.9.3/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "be374b0ddd7649af2145d4e3cad2a38efdf1d147418ff9fb1d43bc9618693d6a"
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
