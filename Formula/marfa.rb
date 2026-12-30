# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.190/marfa-0.0.190-darwin-arm64.tar.gz"
      sha256 "91261c8b3ccb977c464ea0021732129b6c3fa27e4543973edc98c9c495cfd64d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.190/marfa-0.0.190-linux-aarch64.tar.gz"
      sha256 "98b4162604ae0e8ceef6d38e28ac74b358b09bcae8b023e0a93adc043534dbdb"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.190/marfa-0.0.190-linux-x86_64.tar.gz"
      sha256 "6e80b465d3f29694576cc0d2667e3f25c12aec48e471cd587cf9d641e017b453"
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
