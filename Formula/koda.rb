class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.8.3"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.8.3/koda-aarch64-apple-darwin.tar.gz"
    sha256 "be7828cfb323280f2831247c14f7fc52a02737cf1fe4b38009d55db93f6f2ddb"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.8.3/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a5d21fd83abc1721d4c6f07f9fbb7a589aa89e4f307135423e09d17c3cb8d9fd"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.8.3/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "382672e4a5cbf4517d67dc919d7a5dc3a19aac98f5ad7a2b41cd427cbde92f92"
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
