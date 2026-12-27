# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.180/marfa-0.0.180-darwin-arm64.tar.gz"
      sha256 "40683859e0dc1d7f8b5e46e9848269bb323dbfce0a8fd6940fa16fa3d02b0fe1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.180/marfa-0.0.180-linux-aarch64.tar.gz"
      sha256 "9500495e88b28dae9103240c942c67a3bf2e29d93c8548b5280b48451bb6be33"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.180/marfa-0.0.180-linux-x86_64.tar.gz"
      sha256 "071eb914ed7ae33d2dd463c0b33d4ddc4ac9f953e4129afc6231a91b769fa836"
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
