# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.179/marfa-0.0.179-darwin-arm64.tar.gz"
      sha256 "141b270711f5af5af4e934b301f439c3c527591ed670ee9c0183a730aa699bef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.179/marfa-0.0.179-linux-aarch64.tar.gz"
      sha256 "f6512d8191271e2cc387928867346f92a35f07ef37432192efd522b5c1b3fb96"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.179/marfa-0.0.179-linux-x86_64.tar.gz"
      sha256 "ea72bd28a6f91d03068f9d6601289cf4db13ea0d55c400b87ff96dc8aad4eeac"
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
