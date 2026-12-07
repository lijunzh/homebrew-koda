class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.9.1"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.9.1/koda-aarch64-apple-darwin.tar.gz"
    sha256 "b2af57170f36e896596f48f1c9a2791c7066bb18ff35d1a004140b3499003014"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.9.1/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dbc472a103cb3748f03aeb16a0aa53ab6e4709bb26c02b8cc094c07c50310864"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.9.1/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0c2903ff852617a92dfd219968c7f31eb4288915ee1fad1ed144b685a7b4da79"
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
