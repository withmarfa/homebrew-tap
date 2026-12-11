# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.145/marfa-0.0.145-darwin-arm64.tar.gz"
      sha256 "784b8ce58edb5f8a7b8da87cdb08db1ae1cc313a077f641a961195646da90ab1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.145/marfa-0.0.145-linux-aarch64.tar.gz"
      sha256 "dba76b53cbe548acbfb41b64260e29f4d65117386d98adf490be558fee58c7cd"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.145/marfa-0.0.145-linux-x86_64.tar.gz"
      sha256 "a40d57b92cdb67b2e9236db96e98f8b6c6cf02fdcbc7e06191eb1b1eaff9a139"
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
