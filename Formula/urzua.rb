class Urzua < Formula
  desc "Governance engine for decision records: ADRs, RFCs, specs and milestones as data"
  homepage "https://github.com/urzuahq/urzua"
  # The Linux archive is the default so every OS and CPU resolves a url, which
  # Homebrew requires; depends_on then refuses the CPUs with no build.
  url "https://github.com/urzuahq/urzua/releases/download/v0.5.5/urzua-x86_64-unknown-linux-gnu.tar.gz"
  version "0.5.5"
  sha256 "b61cd127f539af7c158686f41d2d44316a8bc24341238df630ad50017a5b248c"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/urzuahq/urzua/releases/download/v0.5.5/urzua-aarch64-apple-darwin.tar.gz"
      sha256 "a43ac4a2480c354f0d5b39063cc1bd3cee0f95db3ce1ae4d5ab6eaa2fc0a2772"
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
