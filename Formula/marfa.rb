# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.194/marfa-0.0.194-darwin-arm64.tar.gz"
      sha256 "ab491a772094fae00eeca4977d5d60f78e5553a73ecfb3ae899193a4497a0474"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.194/marfa-0.0.194-linux-aarch64.tar.gz"
      sha256 "5394bf9ed75dba9524aac3b8a3086786eefcbb5b323569cce852fe88e130b561"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.194/marfa-0.0.194-linux-x86_64.tar.gz"
      sha256 "91041662c20535ed3a67e800a47cfe8b4baaa620037f068d9e2bb7a0d464306e"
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
