class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.9.0"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.9.0/koda-aarch64-apple-darwin.tar.gz"
    sha256 "29dc19c2e2b68a762882dd95a30e106c1a4e4407682514e5544f047fc15ebe14"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.9.0/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "df499f3c96dc337d66a5f9101be8760cc01f9dc4c26fd002778af9cea186b061"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.9.0/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f6faed845fe470080a9353e80ca1954a097d863ed4a91c0f6df180336794e545"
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
