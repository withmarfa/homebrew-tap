# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.203/marfa-0.0.203-darwin-arm64.tar.gz"
      sha256 "76ee8d6a1e522f4a98725756335f6f99a70578b5b0a7888cf25ddb935e3c407f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.203/marfa-0.0.203-linux-aarch64.tar.gz"
      sha256 "067922e92e6032e280d07a0d15019f4e33d43abd699ba7eb71a8eb222d67d426"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.203/marfa-0.0.203-linux-x86_64.tar.gz"
      sha256 "8d0b73b1f7bb317a79b1b598b387a53f22aa347711367764c0f199121fa3096c"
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
