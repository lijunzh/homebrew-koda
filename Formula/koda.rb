class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.10.3"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.10.3/koda-aarch64-apple-darwin.tar.gz"
    sha256 "cbf8342552b73087a423860125981fdb9e2259da42785b0d1f4896746dd4b182"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.10.3/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3e00ae2a6fd7424797a792ade273a47ea98a91d66bfbe38f7c37dcc17169c290"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.10.3/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "efd5c39c932da511776f9d4f819d0464ce3481e2f350bede7fa514f3f6e8d03f"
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
