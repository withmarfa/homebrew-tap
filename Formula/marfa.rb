# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.135/marfa-0.0.135-darwin-arm64.tar.gz"
      sha256 "3e6342f5bfc79c8f1ca1385f7f8ca8aa1f1e9ef58efa5b4712f37bcad81efd3d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.135/marfa-0.0.135-linux-aarch64.tar.gz"
      sha256 "f28402aa09c7e6e04e85637c45b5f3cb99405e9a2f7cb4fa33246cd7006a0e27"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.135/marfa-0.0.135-linux-x86_64.tar.gz"
      sha256 "d5bd2b236f61a7e4461454b136771b3720ef078366bdc18c105ab991be340454"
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
