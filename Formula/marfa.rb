# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.148/marfa-0.0.148-darwin-arm64.tar.gz"
      sha256 "f2e3a52e6f06e92a16967c901c63b90cdc2b3a89d3b1f3ff631d368fbe5c6b6e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.148/marfa-0.0.148-linux-aarch64.tar.gz"
      sha256 "83c4113628e901b3a496d70b5c7a3c246997d5e5bf0d38add2451ded248c850c"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.148/marfa-0.0.148-linux-x86_64.tar.gz"
      sha256 "0849a6fcfc1dd0fc9744cdaa010fc2223c2d8f3bc3d0626b8f041eb934651327"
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
