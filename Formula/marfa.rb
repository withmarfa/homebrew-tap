# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.201/marfa-0.0.201-darwin-arm64.tar.gz"
      sha256 "392899760b41653b904103ee0398bd1e0febf3595e53e3f80cdd0a218c50edec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.201/marfa-0.0.201-linux-aarch64.tar.gz"
      sha256 "4e31389f92b04770744c52fa0bd05161e522159927ed0ae1698f0ba53e253a87"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.201/marfa-0.0.201-linux-x86_64.tar.gz"
      sha256 "a17288ed3cbf942bc19e812fd8880c8e949362e27cf1cc1d373750f9a6ab3423"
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
