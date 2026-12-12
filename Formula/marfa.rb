# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.147/marfa-0.0.147-darwin-arm64.tar.gz"
      sha256 "51cbd6f3d27d2211a63dfb90576ee60b8bff6ab4e2d258cdfb97ab1663e8e13f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.147/marfa-0.0.147-linux-aarch64.tar.gz"
      sha256 "5c7cde29b89f7f4ba1b2388d4cbe97c51f95e1951870e0728bfad3b330a4edd1"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.147/marfa-0.0.147-linux-x86_64.tar.gz"
      sha256 "0e812c187c4d5031bd8d97c7b10365b524320ebdf99593b4c6695f13e0b60a86"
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
