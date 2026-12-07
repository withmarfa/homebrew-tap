# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.136/marfa-0.0.136-darwin-arm64.tar.gz"
      sha256 "07be09a40eba9b50b8ca5c4f539fb13cab9ce6951625dba7e2cc21db32e3f5b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.136/marfa-0.0.136-linux-aarch64.tar.gz"
      sha256 "7875fd2d9e5790236e90977032ae63e5eb28380cda16d6400068ca01903da574"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.136/marfa-0.0.136-linux-x86_64.tar.gz"
      sha256 "504f4b67b3c7bf67cbbb41dd35e5ee90158952780c5fdcec68bb20cf8dcd81d9"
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
