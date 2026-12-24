class Urzua < Formula
  desc "Governance engine for decision records: ADRs, RFCs, specs and milestones as data"
  homepage "https://github.com/urzuahq/urzua"
  # The Linux archive is the default so every OS and CPU resolves a url, which
  # Homebrew requires; depends_on then refuses the CPUs with no build.
  url "https://github.com/urzuahq/urzua/releases/download/v0.5.2/urzua-x86_64-unknown-linux-gnu.tar.gz"
  version "0.5.2"
  sha256 "56ec2ee85e0e66268195d0fd83335f217a1303b281149029b44d2cd9f5e1c60c"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/urzuahq/urzua/releases/download/v0.5.2/urzua-aarch64-apple-darwin.tar.gz"
      sha256 "4f8fedbc40beb0109f0b1f8ccc9dc039d9c6d9697931bd3f66101a8080b4fb95"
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
