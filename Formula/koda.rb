class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.9.10"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.9.10/koda-aarch64-apple-darwin.tar.gz"
    sha256 "535a0a13260a6454e07ee2d2c23f889fc8a63952e0b20cdd19bb75890f572da9"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.9.10/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c7f260fc6ff3c3e6520fc1120c382cf64131a3ae4ea39fb6df5df08c8d9f962f"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.9.10/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9bf8bfa7b021f08f73a9dd551ef88c58cc0019ef53c543baa57e5598321a3fdf"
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
