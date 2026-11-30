# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.121/marfa-0.0.121-darwin-arm64.tar.gz"
      sha256 "91f5bf4d9905c7866191dc8f6213b28d510023f0bf51c287576dad1212683a54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.121/marfa-0.0.121-linux-aarch64.tar.gz"
      sha256 "b62b293f87da9aa94821eb0e101e8708a5aa65a84c5f05f953376f610f2f628e"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.121/marfa-0.0.121-linux-x86_64.tar.gz"
      sha256 "2b19bb2e7b353be49ea4037611781e27738449336ce78ed2a011a279aee9cd8d"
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
