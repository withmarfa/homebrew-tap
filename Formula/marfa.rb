# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.129/marfa-0.0.129-darwin-arm64.tar.gz"
      sha256 "81290665cb48565415e9e6c07548770f6200c46a7f0acc7e6a2d57b3226e3b09"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.129/marfa-0.0.129-linux-aarch64.tar.gz"
      sha256 "3462315b186a98b4356d0a89e2e5ca7b5a6550f4682e2e7b1da7916070b0874b"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.129/marfa-0.0.129-linux-x86_64.tar.gz"
      sha256 "a22d1140cb88109eae4e05dd96779e083a7d8431e20c1918d947357e4935ff55"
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
