class Urzua < Formula
  desc "Governance engine for decision records: ADRs, RFCs, specs and milestones as data"
  homepage "https://github.com/urzuahq/urzua"
  # The Linux archive is the default so every OS and CPU resolves a url, which
  # Homebrew requires; depends_on then refuses the CPUs with no build.
  url "https://github.com/urzuahq/urzua/releases/download/v0.4.28/urzua-x86_64-unknown-linux-gnu.tar.gz"
  version "0.4.28"
  sha256 "dc8663be080054651787d1d896aaa6b069f944482e5ff438baad15ccb97d0544"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/urzuahq/urzua/releases/download/v0.4.28/urzua-aarch64-apple-darwin.tar.gz"
      sha256 "98d017043c8cac90f17a5d2d1cc0300b12bed684e0f5fe565de90b8232a4b0b9"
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
