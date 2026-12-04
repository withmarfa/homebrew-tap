# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.126/marfa-0.0.126-darwin-arm64.tar.gz"
      sha256 "99b487a440d06c13a13f10efed4bac0283e00dbb84dbd2e90b80e2565fc7f804"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.126/marfa-0.0.126-linux-aarch64.tar.gz"
      sha256 "7b0dee0eada28bed444aa477efa16cc46de1461d56e8fc2206543bb9aed991ff"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.126/marfa-0.0.126-linux-x86_64.tar.gz"
      sha256 "22caa92578cb714ba92d2cab1e47c1465f0231b296d4d224344d9d05eeb5c8f1"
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
