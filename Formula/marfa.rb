# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.139/marfa-0.0.139-darwin-arm64.tar.gz"
      sha256 "62c0a1a071cf7255d75872e516487fb7ff9b718d3063a87b321d19869690c002"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.139/marfa-0.0.139-linux-aarch64.tar.gz"
      sha256 "caab98f9dcb23bf5d4bab1485f23aa0f46095267488eaf9ee9a4a7e6f7bbe391"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.139/marfa-0.0.139-linux-x86_64.tar.gz"
      sha256 "9c6d92c8fe1aad19c321c8d908f9eb18093cc0d1d00ba4cf99b26d4dfa9b1c85"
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
