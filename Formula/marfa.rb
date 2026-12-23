# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.167/marfa-0.0.167-darwin-arm64.tar.gz"
      sha256 "d340235e4557a4a2bcd92f8fd5a68b1ec1edbc4aa3d05047367b1348d7805de2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.167/marfa-0.0.167-linux-aarch64.tar.gz"
      sha256 "577afe12fc66b82db1614d968b4321e0fbfe4eb744566cbb0422428c84454ba4"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.167/marfa-0.0.167-linux-x86_64.tar.gz"
      sha256 "daaa33b3aed8003954f4b6d68047adff306461fc14db486e7f663ebda576d61c"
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
