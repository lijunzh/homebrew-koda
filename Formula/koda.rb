class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.10.6"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.10.6/koda-aarch64-apple-darwin.tar.gz"
    sha256 "b566124b3e327004be494b49a311208717f0969690c0ada55161d08af8d80146"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.10.6/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d17d4bf6a08c4e0f5153396925126082a30528ea353a5740a26aec258c3daeed"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.10.6/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "73a2418489009791a837cb5c95430874405191d6c51424fb769065cf65a17984"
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
