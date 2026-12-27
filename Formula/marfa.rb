# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.178/marfa-0.0.178-darwin-arm64.tar.gz"
      sha256 "86a846ada442ed8bde499652def9182aee33c12542657d16c8227ba6ebb0888a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.178/marfa-0.0.178-linux-aarch64.tar.gz"
      sha256 "5f5e666fa8bdc6f1f849b5263ad41b26394c52ab682c76f2de70a36d7afd3b71"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.178/marfa-0.0.178-linux-x86_64.tar.gz"
      sha256 "34590a10964107e50ba6417e711e551ed9f606a7fe22f36f97bf17d0db2c7733"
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
