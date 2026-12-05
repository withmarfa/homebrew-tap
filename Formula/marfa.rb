# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.130/marfa-0.0.130-darwin-arm64.tar.gz"
      sha256 "d26740575ae0076b5a49a50a77b80c6c8c2a52e8c7f609db5141a5631434ad65"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.130/marfa-0.0.130-linux-aarch64.tar.gz"
      sha256 "6b60356585e92a1f071ef071da713a8be63c7d26d376a8a9181d713a462313c0"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.130/marfa-0.0.130-linux-x86_64.tar.gz"
      sha256 "1cc6ff48cf4e3cf922d5c777c9fd09a7b8493c32772fed0188997ecb5a93b54b"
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
