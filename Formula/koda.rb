class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.9.6"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.9.6/koda-aarch64-apple-darwin.tar.gz"
    sha256 "ee0e828e280ad76e94c20554eb5c39ff47d69670f03d425515ddca7cc54e3eea"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.9.6/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ae68bc746b31cb1c81b748e1570b8e21504a8de12b97661659fb9a6756fdf328"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.9.6/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b402652f74325db6e87d2b81ddd158c0ede73920e78bad2ebd563112b5a9b942"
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
