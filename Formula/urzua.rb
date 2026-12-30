class Urzua < Formula
  desc "Governance engine for decision records: ADRs, RFCs, specs and milestones as data"
  homepage "https://github.com/urzuahq/urzua"
  # The Linux archive is the default so every OS and CPU resolves a url, which
  # Homebrew requires; depends_on then refuses the CPUs with no build.
  url "https://github.com/urzuahq/urzua/releases/download/v0.5.4/urzua-x86_64-unknown-linux-gnu.tar.gz"
  version "0.5.4"
  sha256 "344f7cd49b56d31deccbdfdb84ec251e2984ba8ac5862767de8da4d8b14b5fed"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/urzuahq/urzua/releases/download/v0.5.4/urzua-aarch64-apple-darwin.tar.gz"
      sha256 "15342edf176b375ebe33f4164f840fb5e508166a0546997167e8da8c4c9f77e6"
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
