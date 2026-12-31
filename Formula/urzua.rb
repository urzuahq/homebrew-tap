class Urzua < Formula
  desc "Governance engine for decision records: ADRs, RFCs, specs and milestones as data"
  homepage "https://github.com/urzuahq/urzua"
  # The Linux archive is the default so every OS and CPU resolves a url, which
  # Homebrew requires; depends_on then refuses the CPUs with no build.
  url "https://github.com/urzuahq/urzua/releases/download/v0.5.6/urzua-x86_64-unknown-linux-gnu.tar.gz"
  version "0.5.6"
  sha256 "f7f2ee41462b84cebdfcc2fc48b0d421f2289111f8759988d9bb0cc3e9d854a1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/urzuahq/urzua/releases/download/v0.5.6/urzua-aarch64-apple-darwin.tar.gz"
      sha256 "35f25722d84005d405ab254224c8f9286802aa72d27bb095878174eafcb17826"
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
