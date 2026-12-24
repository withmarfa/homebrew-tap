# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.169/marfa-0.0.169-darwin-arm64.tar.gz"
      sha256 "5d3879c8f5ed2678c5419c3dd550b0ef8495e764c866dcbc3bdf7e0837fd8520"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.169/marfa-0.0.169-linux-aarch64.tar.gz"
      sha256 "11f2acfd68b73d0e2d04706f779ebf0c6ad842a5d1f657515ce8b5536be170ce"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.169/marfa-0.0.169-linux-x86_64.tar.gz"
      sha256 "9f3334858ef83d423d4a8a3b54d5fab519d0d8a79e1a2c584d67eea3ce8760e4"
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
