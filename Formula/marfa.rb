# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.202/marfa-0.0.202-darwin-arm64.tar.gz"
      sha256 "0471d578f8d32ef51574528c09905d7c5272e4ea38062059b5a56448d029caa4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.202/marfa-0.0.202-linux-aarch64.tar.gz"
      sha256 "1806b8b34b5a7b050a716dd228a472929db162ffb17d3d3a49caba5988a953d8"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.202/marfa-0.0.202-linux-x86_64.tar.gz"
      sha256 "2b4979a3a0b317cdb1f721a18e081e511681e549ed08053979c03cc9c6c1a32d"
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
