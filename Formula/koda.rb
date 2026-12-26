class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.9.13"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.9.13/koda-aarch64-apple-darwin.tar.gz"
    sha256 "87bdb044061090e9d919fd7656cfd7320370d42e013dcc6c74f11a319c969766"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.9.13/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6ec02101e589bcde024ec188fcbfa2bd2faf7afac055ad4ea7804426a7cd10e2"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.9.13/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "582d3070c73c589349bb7676d2dfd47d291303f83dd1d63943456a8905932834"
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
