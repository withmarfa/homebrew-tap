# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.122/marfa-0.0.122-darwin-arm64.tar.gz"
      sha256 "002ea77ff8f5ab3e6a5791f42a0a13514199dde5774e3f4d26f5a2e99fb0183e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.122/marfa-0.0.122-linux-aarch64.tar.gz"
      sha256 "c46f636b2206c2b784a3431e5cdb516bb2d927a320368335d84d221e1fb0c236"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.122/marfa-0.0.122-linux-x86_64.tar.gz"
      sha256 "4f4695742765eaae35f5e23eef39bb86366796f7bc8abaa464fca55795800af9"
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
