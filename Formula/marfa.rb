# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.151/marfa-0.0.151-darwin-arm64.tar.gz"
      sha256 "3226873f86199725c3c5ecaeb3979d621c294b0cc6491a0886002f4c9c2bfc6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.151/marfa-0.0.151-linux-aarch64.tar.gz"
      sha256 "ffa2fa1123d9c48545581b00ee0eada7a6064e01f4261515ca03ba3feb2b7099"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.151/marfa-0.0.151-linux-x86_64.tar.gz"
      sha256 "d3a15d6d42a5924c2fce64087ae2fe7d654ca6f8b51a6b3a05b61d13c0a03904"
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
