class Urzua < Formula
  desc "Governance engine for decision records: ADRs, RFCs, specs and milestones as data"
  homepage "https://github.com/urzuahq/urzua"
  # The Linux archive is the default so every OS and CPU resolves a url, which
  # Homebrew requires; depends_on then refuses the CPUs with no build.
  url "https://github.com/urzuahq/urzua/releases/download/v0.5.0/urzua-x86_64-unknown-linux-gnu.tar.gz"
  version "0.5.0"
  sha256 "b7d480c53bae1ca996b6cf8cf8d55aff05ab76af0e0f24f789aafeca72bae4e9"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/urzuahq/urzua/releases/download/v0.5.0/urzua-aarch64-apple-darwin.tar.gz"
      sha256 "1d95c169ca27ce8439b815028bc5d3dfb69144c4d916454cc146441d88576ef4"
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
