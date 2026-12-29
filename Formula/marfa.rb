# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.185/marfa-0.0.185-darwin-arm64.tar.gz"
      sha256 "8fba5604eb4a2e14cde49c925ce25e7654c6d1dfaad9fe302513ea3b6e182c15"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.185/marfa-0.0.185-linux-aarch64.tar.gz"
      sha256 "278a0682291c0d508e8d1fe2989fe66ba0a0f793303d8279f2ac43e10e6d5825"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.185/marfa-0.0.185-linux-x86_64.tar.gz"
      sha256 "de1785585b217f8319f551ddb21aec4c1ab8e524b228fffb8efa32fd5682f924"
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
