class Urzua < Formula
  desc "Governance engine for decision records: ADRs, RFCs, specs and milestones as data"
  homepage "https://github.com/urzuahq/urzua"
  # The Linux archive is the default so every OS and CPU resolves a url, which
  # Homebrew requires; depends_on then refuses the CPUs with no build.
  url "https://github.com/urzuahq/urzua/releases/download/v0.5.3/urzua-x86_64-unknown-linux-gnu.tar.gz"
  version "0.5.3"
  sha256 "d2951992de36bdf6ce4901b0c7f62747647f652c37502e383181a5b10453ab78"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/urzuahq/urzua/releases/download/v0.5.3/urzua-aarch64-apple-darwin.tar.gz"
      sha256 "12a643b74c69e636e03a22bca23df4b7d75494be5ce3e81d0c1b254bca0c56a0"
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
