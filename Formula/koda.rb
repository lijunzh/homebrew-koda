class Koda < Formula
  desc "High-performance AI coding agent built in Rust"
  homepage "https://github.com/lijunzh/koda"
  version "0.10.4"
  license "MIT"

  # Apple Silicon only since 0.7.1: on an Intel Mac, Homebrew says
  # the formula needs ARM64; `cargo install koda-cli --locked` works.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lijunzh/koda/releases/download/v0.10.4/koda-aarch64-apple-darwin.tar.gz"
    sha256 "bbf29ef63b81a11496d6e0383a58613d95ef13dbaafb605cb543720d8030c2f8"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/koda/releases/download/v0.10.4/koda-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7c4fc1f455f869f12aa2780eaf92b779239829885a9216bd0f9fc2dcab9d769c"
    else
      url "https://github.com/lijunzh/koda/releases/download/v0.10.4/koda-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e83810e0f3307515dac16a983dd7f51f5041b608f580f71e28e3d7e16ab9e104"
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
