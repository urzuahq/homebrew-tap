class Urzua < Formula
  desc "Governance engine for decision records: ADRs, RFCs, specs and milestones as data"
  homepage "https://github.com/urzuahq/urzua"
  # The Linux archive is the default so every OS and CPU resolves a url, which
  # Homebrew requires; depends_on then refuses the CPUs with no build.
  url "https://github.com/urzuahq/urzua/releases/download/v0.5.1/urzua-x86_64-unknown-linux-gnu.tar.gz"
  version "0.5.1"
  sha256 "ab893101cab9228377d0689a5c504a489840acb7e4e8d679836cedbdac675ba9"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/urzuahq/urzua/releases/download/v0.5.1/urzua-aarch64-apple-darwin.tar.gz"
      sha256 "caa5e2a954d5aa37ba461b98d83d590fb68d2bf74541234a4015ee9cb16a4f22"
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
