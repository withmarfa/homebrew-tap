# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.175/marfa-0.0.175-darwin-arm64.tar.gz"
      sha256 "9e1393d820d7e3514877566abf93b70b7d4bd68b11fddeb1a386c4995e007392"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.175/marfa-0.0.175-linux-aarch64.tar.gz"
      sha256 "917de09c501c5ee414a04d708b5bf08ebbcae019b8cee6c54adbd1cc63a50098"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.175/marfa-0.0.175-linux-x86_64.tar.gz"
      sha256 "4520487adb2ec95fd088731d232143c5b081b4064507505820e338b2e85be504"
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
