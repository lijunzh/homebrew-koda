class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.8.9"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.8.9/koda-aarch64-apple-darwin.tar.gz"
    sha256 "fc668f4afec1a8fdef74fca65d7598a6832021a7ad427a30c73c5acbb9228f1f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.8.9/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b3b178eca230794a8e0a9f63c73ba968a764b74ef7adde6b7b47937a21ec57d6"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.8.9/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "be24dc37687e89c987198f9c9714691efde68ee1e9d39e273df4c87b1f700e8b"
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
