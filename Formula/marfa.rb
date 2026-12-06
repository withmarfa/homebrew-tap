# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.133/marfa-0.0.133-darwin-arm64.tar.gz"
      sha256 "24a05b4b429e3d05b151f22c02cd4e67122174ab815f3ce86da3a3fb5f12bd6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.133/marfa-0.0.133-linux-aarch64.tar.gz"
      sha256 "9ec62843828eeb21eec1bdcd79e16b673512a485dfde303e55c6a22e849fa133"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.133/marfa-0.0.133-linux-x86_64.tar.gz"
      sha256 "3c2825c2cc9102421132cb75805b65cdb2c996847e4cd90eae6940ec6aab71ba"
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
