# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.181/marfa-0.0.181-darwin-arm64.tar.gz"
      sha256 "193c649d1305c32fc29147282ad83a5d198d036475349b4541d8b45b37df2504"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.181/marfa-0.0.181-linux-aarch64.tar.gz"
      sha256 "a84fec1694ef65605d2778c2edcefe16c49dcc08d246821b0164e19f6982cb72"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.181/marfa-0.0.181-linux-x86_64.tar.gz"
      sha256 "d8431dd452a7aa4c11dc38b32cd58a44859fb2a578ee197b637b58d1c38c8b5f"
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
