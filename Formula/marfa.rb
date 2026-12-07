# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.137/marfa-0.0.137-darwin-arm64.tar.gz"
      sha256 "df56116826d497362e49672d681d83a4d04cc032a1e6cac4c535d62cb65cd8f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.137/marfa-0.0.137-linux-aarch64.tar.gz"
      sha256 "d613162b74f6caee0d17936474ef740445527315e8fbf52f8a9ff84fd9521ef9"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.137/marfa-0.0.137-linux-x86_64.tar.gz"
      sha256 "e520a11e8d37a68f7c22534966bdf4e8bdc0838d40de27862f420b871a6f3643"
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
