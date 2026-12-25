class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.9.11"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.9.11/koda-aarch64-apple-darwin.tar.gz"
    sha256 "0e41553c6d8cd09a823fbb645cc104db11e27e6cad8b1797ad9d77dfc608e75e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.9.11/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "741367c284c4a2904c2476390d33f1b2cbd712dc3db8384819a41cb6ed932f11"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.9.11/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b886eb388c95c6dad8f3832086ce8b988eb3b285caed12b6ecd859fd52d3712"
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
