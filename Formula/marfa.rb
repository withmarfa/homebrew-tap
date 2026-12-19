# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.157/marfa-0.0.157-darwin-arm64.tar.gz"
      sha256 "9fce851dfa13779eaf22c7f5a6e50c72c415cfe9b165d92e5affbd3ef5221d83"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.157/marfa-0.0.157-linux-aarch64.tar.gz"
      sha256 "111440d494621d0188466e39a6ce9d7858e22fd23fee04a53c8b83c39c9a35b8"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.157/marfa-0.0.157-linux-x86_64.tar.gz"
      sha256 "34df94f8dc4e5254da5218827dae2ab5533c014ba7c9f35d9f2b6fe383f9dbf0"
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
