# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.123/marfa-0.0.123-darwin-arm64.tar.gz"
      sha256 "aa6cbfac7c939a4cd5dcd96f2472df8864bde6b7345d59e50c61759daec4c633"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.123/marfa-0.0.123-linux-aarch64.tar.gz"
      sha256 "cae1087cbf0901e1574357d444d9551530b06dddd2fcfae2ef5ff7cc7d3283cc"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.123/marfa-0.0.123-linux-x86_64.tar.gz"
      sha256 "53c6b7005cbd086c21505b2c35c57eed857a7e962e010fb1867a3846e7a963e3"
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
