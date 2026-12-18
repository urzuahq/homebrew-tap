class Urzua < Formula
  desc "Governance engine for decision records: ADRs, RFCs, specs and milestones as data"
  homepage "https://github.com/urzuahq/urzua"
  # The Linux archive is the default so every OS and CPU resolves a url, which
  # Homebrew requires; depends_on then refuses the CPUs with no build.
  url "https://github.com/urzuahq/urzua/releases/download/v0.4.30/urzua-x86_64-unknown-linux-gnu.tar.gz"
  version "0.4.30"
  sha256 "e56ae4fe380f13da6b4fe304e4d6b28e66c41be9db2d0c30ca3ec35990bb977e"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/urzuahq/urzua/releases/download/v0.4.30/urzua-aarch64-apple-darwin.tar.gz"
      sha256 "7668ff01305fba77823b37725faf5cf23e12c8e37111db52e972496eef42ccbc"
    end
  end

  on_linux do
    depends_on arch: :x86_64
  end

  def install
    bin.install "urzua"
  end

  test do
    assert_equal "urzua #{version}", shell_output("#{bin}/urzua --version").strip
  end
end
