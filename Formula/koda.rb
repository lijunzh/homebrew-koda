class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.10.1"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.10.1/koda-aarch64-apple-darwin.tar.gz"
    sha256 "092f1a94f0da921ecdc95df285ae98ab57fedc7a5a487a5be74f90361f9d3300"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.10.1/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d85114b93a7f4f3e8bcc42b91dbdad9c19e810fe00e6e47aa45a93de432ca1f1"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.10.1/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ea2cf392f154550616126c671fb43527b1234e7de1951e6c1def59720e8db0ca"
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
