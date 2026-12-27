class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.10.2"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.10.2/koda-aarch64-apple-darwin.tar.gz"
    sha256 "b2d116e03b91342dbf8c20613cef91a3640d7200fb81a4618632de97f8602b39"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.10.2/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ec9adf9c0d66dc520ff6f148b1e65544604172ef3cc0433cdebc52bb30263589"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.10.2/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "15596ded8141347649f9246b8d684ba450dfca1759fd5bd6391c9f667db390bc"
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
