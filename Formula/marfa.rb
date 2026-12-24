# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.170/marfa-0.0.170-darwin-arm64.tar.gz"
      sha256 "526ed7a88f0cabd346dcff2cbd26a78fc1929ff837a09c68c3bbd90707a33567"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.170/marfa-0.0.170-linux-aarch64.tar.gz"
      sha256 "5ce5dd26cc8f125133b6c4a5da0898d8bd818139c9c9c96dd672147a4c6030a6"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.170/marfa-0.0.170-linux-x86_64.tar.gz"
      sha256 "a8f3f92dce659a1ca1bba48d516bdf21d609ef70fad5653804eb4956561a6221"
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
