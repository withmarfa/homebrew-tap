# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.173/marfa-0.0.173-darwin-arm64.tar.gz"
      sha256 "25b5f7e185122df9b73e98d3c682fcb508cb1f9b9b83ef7325f843e1d2efebc5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.173/marfa-0.0.173-linux-aarch64.tar.gz"
      sha256 "39a586aeaf79c272bbd027536a883fe74c395537a2af871a1c7c049581fb57b7"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.173/marfa-0.0.173-linux-x86_64.tar.gz"
      sha256 "1d157bc0ff8696db22b5d3fabe342fa2e2366451d5699854161100272619b8f8"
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
