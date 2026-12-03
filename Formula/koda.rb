class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.8.7"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.8.7/koda-aarch64-apple-darwin.tar.gz"
    sha256 "55d065ec1e046c5599d2c0c5dafaa321264c85d69108997ecd881767bcc51090"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.8.7/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f4457aa3615c05832f860f48eeca9f9740a12842c2242fe4005f12e53c7e7fc4"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.8.7/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ed2eead218c747ff167582fef71dc4f00ca69f744c9ad0c1eed7e326d0f55915"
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
