# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.132/marfa-0.0.132-darwin-arm64.tar.gz"
      sha256 "d22833d1e930501828090b1e52938c4a129b37da16f5e7cb334c96e931de9e64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.132/marfa-0.0.132-linux-aarch64.tar.gz"
      sha256 "e38d09b1a16cc55c2b769c2e03ce0a97060d655c30125f23a921b587fac165f6"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.132/marfa-0.0.132-linux-x86_64.tar.gz"
      sha256 "e751d45dbd68b6d729fe6f73bf384df0e72ab5782c82d8bfbd4c2f5f488553b0"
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
