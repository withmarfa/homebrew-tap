# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.141/marfa-0.0.141-darwin-arm64.tar.gz"
      sha256 "e8aac4c94517ed5d9ef4dbdd24609eafbbd94646b2e390176975e9cc068c9907"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.141/marfa-0.0.141-linux-aarch64.tar.gz"
      sha256 "70df1b890e958796e56b852796ecddeba3d89ec7ca0be067a9d5640f64132557"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.141/marfa-0.0.141-linux-x86_64.tar.gz"
      sha256 "7f4fd34406fe4bbac13c4d4b550ce3e49719c5c907f01edaa71b008016409502"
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
