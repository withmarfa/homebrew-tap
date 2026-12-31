# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.193/marfa-0.0.193-darwin-arm64.tar.gz"
      sha256 "75a6ccb084279ce81ab1fed850a2857c27a70bc2c4caa4f52fc2b127cbbd34db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.193/marfa-0.0.193-linux-aarch64.tar.gz"
      sha256 "f7b66dfa10d653a2cc34db037eb31b08d0dac812783a08ad782d16b6cbf82aa5"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.193/marfa-0.0.193-linux-x86_64.tar.gz"
      sha256 "8a8eeb50afa190a468c314279c3d441c45a3b81e74fe49a71f54a154cf784726"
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
