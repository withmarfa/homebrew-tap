# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.161/marfa-0.0.161-darwin-arm64.tar.gz"
      sha256 "f763e0ddf4ec17cc7bd5ecbd278e41cc78699a26dd674062e6f66c43a650549e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.161/marfa-0.0.161-linux-aarch64.tar.gz"
      sha256 "70693226dc1459c7b045c82e0978ccbcb252a9712c29d7ea77def7384f14eacc"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.161/marfa-0.0.161-linux-x86_64.tar.gz"
      sha256 "5987d0c129f90a4817baf02e52be5aee50306c74af5a9bf2693d554d6c91e6e5"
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
