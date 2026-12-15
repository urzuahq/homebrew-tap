class Urzua < Formula
  desc "Governance engine for decision records: ADRs, RFCs, specs and milestones as data"
  homepage "https://github.com/urzuahq/urzua"
  # The Linux archive is the default so every OS and CPU resolves a url, which
  # Homebrew requires; depends_on then refuses the CPUs with no build.
  url "https://github.com/urzuahq/urzua/releases/download/v0.4.27/urzua-x86_64-unknown-linux-gnu.tar.gz"
  version "0.4.27"
  sha256 "854ae4775d1c01e8b9478e4191a63849e79ad474feb2e10f3d346cc802b67591"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/urzuahq/urzua/releases/download/v0.4.27/urzua-aarch64-apple-darwin.tar.gz"
      sha256 "a4821a06ac251cc22529549cbdc9f36b81f77d0416089aa100a24c83e1442756"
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
