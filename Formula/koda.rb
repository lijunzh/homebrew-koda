class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.9.4"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.9.4/koda-aarch64-apple-darwin.tar.gz"
    sha256 "6fec24878e108b266800034783eb3dfa1cedd50f81ba08a8a06df1eec9554174"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.9.4/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "779f3383232a9b9475c9ce78926d3f81fca6de3a8e20eaa623ea44e98d0230dc"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.9.4/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4090ab09accaa1c8c4de3ed229ccd85cae39994e13339a6a70647bd7021cda4b"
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
