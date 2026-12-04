# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.128/marfa-0.0.128-darwin-arm64.tar.gz"
      sha256 "db86836acf70b269186216bb1b5e6412b84a10ee5162cc3be53ec33fb51f256b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.128/marfa-0.0.128-linux-aarch64.tar.gz"
      sha256 "3ab0bc6091ecde22be0f30e2f44523c1bffc0e1536bde8db17d98fe3dae2bfd1"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.128/marfa-0.0.128-linux-x86_64.tar.gz"
      sha256 "3092e3cb087466405b77b5c72760203974530356a1557bce853563aad295de2e"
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
