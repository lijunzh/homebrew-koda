class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.9.2"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.9.2/koda-aarch64-apple-darwin.tar.gz"
    sha256 "61c09242592c9c87ec878d043910d79fb1d8bfb78768afc76f34e56a6e13ae55"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.9.2/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6b596f54a8f7f2a0311697036b4bd7208cf1fc475cedb09606f48af5583f1527"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.9.2/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "33da3d98500fabd66288237477046bbdb8bf5bd3cd6d42417260d74f82be825a"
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
