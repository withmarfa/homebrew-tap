# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.134/marfa-0.0.134-darwin-arm64.tar.gz"
      sha256 "5989495dd410d89d1b3ed871f2273cd57426fbe30848218453a479a0a61ccd24"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.134/marfa-0.0.134-linux-aarch64.tar.gz"
      sha256 "ca6a0b750dae10e336e26bc31c4eebd6877c969cc1c28804030a4048f9d6b6e3"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.134/marfa-0.0.134-linux-x86_64.tar.gz"
      sha256 "9c270d4ec2a3d667e2c1ba92c3ec5e51a6a898093ca5ab981f24e0d5ef105b37"
    end
  end

  def install
    # The server looks for cloudflared beside itself, so the three programs stay together
    # in libexec and only the two commands are linked. Homebrew's own cloudflared is left alone.
    libexec.install "marfa", "marfa-server", "cloudflared"
    bin.install_symlink libexec/"marfa", libexec/"marfa-server"
    doc.install "NOTICES.txt"
  end

  def caveats
    <<~EOS
      Set up a server on this machine:
        marfa server install
    EOS
  end

  test do
    assert_match "marfa #{version}", shell_output("#{bin}/marfa --version")
    assert_match "marfa-server #{version}", shell_output("#{bin}/marfa-server --version")
    assert_match "cloudflared version", shell_output("#{libexec}/cloudflared --version")
  end
end
