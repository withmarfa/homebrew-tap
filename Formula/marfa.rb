# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.184/marfa-0.0.184-darwin-arm64.tar.gz"
      sha256 "60eabebaa49a59de812f8953e78b121fc4a90c1cf8ed946500c9a8f1024ee324"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.184/marfa-0.0.184-linux-aarch64.tar.gz"
      sha256 "18cd77198d6f21bcade8df0e95cbe982def878394578a38830f99e6e3727d1ca"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.184/marfa-0.0.184-linux-x86_64.tar.gz"
      sha256 "14b424a76f6d7b0bea140c04ceb80e669a28ac8e15a2c4890877e24c2889a995"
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
