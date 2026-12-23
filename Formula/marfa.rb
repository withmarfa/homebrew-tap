# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.168/marfa-0.0.168-darwin-arm64.tar.gz"
      sha256 "5415d86b725bc507cb008aac6c54e0dba46b74748f30f5c26db0e60175a84113"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.168/marfa-0.0.168-linux-aarch64.tar.gz"
      sha256 "d2361ece209b5487da5e2e8b89e40532b8338e60ab7fc5b3cf2d26c367271171"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.168/marfa-0.0.168-linux-x86_64.tar.gz"
      sha256 "6cf53200d30dcefd4c22d91a56193d688934b407ea76084e3f4b3d6cad55b2df"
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
