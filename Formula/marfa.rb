# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.156/marfa-0.0.156-darwin-arm64.tar.gz"
      sha256 "cbb56499a793c464d41af12f377aab6b947cb4da5b980773678c2c6ff552a867"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.156/marfa-0.0.156-linux-aarch64.tar.gz"
      sha256 "0f47532d0c0cb9a673e5a7f7d4fb79bf399f8f514005f73f19d68418a9886258"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.156/marfa-0.0.156-linux-x86_64.tar.gz"
      sha256 "9807b5fa38a0a8d068e86fdeee1d9febe35a08e5e7389e46da0b20ff561e4c43"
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
