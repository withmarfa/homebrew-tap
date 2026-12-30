# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.191/marfa-0.0.191-darwin-arm64.tar.gz"
      sha256 "d2a4910835edd01e472c4e0b98902ef92171b36eac0ddece2bda524b6c6a0298"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.191/marfa-0.0.191-linux-aarch64.tar.gz"
      sha256 "51a42a8d31b82f4d67d1b0e5fb867fa6614587afd144fa8cec58afed4ca8f5bf"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.191/marfa-0.0.191-linux-x86_64.tar.gz"
      sha256 "a26cf932ab146d96795f8ab5e9e3ea6f0239b6b4891d3ce4237bdebf328a8fa2"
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
