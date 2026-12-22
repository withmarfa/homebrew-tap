# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.164/marfa-0.0.164-darwin-arm64.tar.gz"
      sha256 "637d6a7ae0a4e00a2facc8f9eb94aefb76022dd3f299ffb8c8df7df64b6d600a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.164/marfa-0.0.164-linux-aarch64.tar.gz"
      sha256 "44caf4a5e875a23891b36ef5d2f1effa5b189494bff3d0249980ce2fa60da174"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.164/marfa-0.0.164-linux-x86_64.tar.gz"
      sha256 "9382cebd8d1ff45fc378e44f0fa0d58b7678228472e2d751288db666019fe634"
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
