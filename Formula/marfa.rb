# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.127/marfa-0.0.127-darwin-arm64.tar.gz"
      sha256 "1860fe3680a3b56ddcb3b3eef4d5e2263962adc18cea6c08966313e771bfc9c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.127/marfa-0.0.127-linux-aarch64.tar.gz"
      sha256 "0b8e3eb0347d3e882ad8a21520d7582c5cac60cbaf4e9f47c4482001cbbeaee5"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.127/marfa-0.0.127-linux-x86_64.tar.gz"
      sha256 "48d38f8d13ecf92a8ff0ae4a061e093acb00a4a359060153d5a396d686b08526"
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
