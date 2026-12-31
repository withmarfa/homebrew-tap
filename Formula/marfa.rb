# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.195/marfa-0.0.195-darwin-arm64.tar.gz"
      sha256 "d256e3673deecbce51762dbe0720c08e15dedbc8fbc8fbd41588c09235f3fcb5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.195/marfa-0.0.195-linux-aarch64.tar.gz"
      sha256 "87554a0fe20b6a13552f55886df6c8aa31b7a1f5df6ca71d98210b9a47ea3b0d"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.195/marfa-0.0.195-linux-x86_64.tar.gz"
      sha256 "b07ec5682c3df2235bfe0c9ab84323ed39ab08d4e6f941d13e177c9951103589"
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
