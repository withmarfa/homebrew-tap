# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.177/marfa-0.0.177-darwin-arm64.tar.gz"
      sha256 "fdaf325e404f69cd86c1afd402344412090a98ac6fb48f4ed97324595e7c762e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.177/marfa-0.0.177-linux-aarch64.tar.gz"
      sha256 "9d57837911e66fff32ffae88663ea658ce7a04c3331a7112e243959d58cc69f7"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.177/marfa-0.0.177-linux-x86_64.tar.gz"
      sha256 "99c4069e1294b4b9e7d70e67d697e0f86c465965a96ea60fef932ab8216c389b"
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
