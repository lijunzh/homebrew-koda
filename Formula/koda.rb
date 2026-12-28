class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.10.5"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.10.5/koda-aarch64-apple-darwin.tar.gz"
    sha256 "df365934b65da660df85f6065b7092f1f473bc277184ef4c701a5786733963eb"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.10.5/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4d8db782c1823d41515df8de00eae621657f4d10295207b791a3212a084deb22"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.10.5/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6b73c40dfdafb59ad76113dc37a6a70aefb86dd10dfbfb26399872283e2bc207"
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
