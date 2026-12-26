class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.9.12"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.9.12/koda-aarch64-apple-darwin.tar.gz"
    sha256 "a018e54a25545eabbf02efb443a107be897f840dc6211aab414e25f0431688e0"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.9.12/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "50500dcb37d4d4729a09d122fcb314fe90b63e61c1f3ab5f953fa685e9345623"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.9.12/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f6d9a85e21c0948c1cf1b3d5eac5eec6a496cf9da4786ade77648679ada5fcff"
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
