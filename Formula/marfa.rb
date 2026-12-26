# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.176/marfa-0.0.176-darwin-arm64.tar.gz"
      sha256 "2290100ba1242470ce56b1b46f907049db23e811e8e0fb17453f3ddcc1446c9c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.176/marfa-0.0.176-linux-aarch64.tar.gz"
      sha256 "7399a619d6cb84e614ef60973adde8103fd04c5779f228d23c3dbd397a7e15a0"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.176/marfa-0.0.176-linux-x86_64.tar.gz"
      sha256 "a4a285d0e21c4cccb3b27ed5adbcfa54adb887347ff8e68c56984e7186002dfd"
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
