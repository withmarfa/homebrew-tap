# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.160/marfa-0.0.160-darwin-arm64.tar.gz"
      sha256 "f4839520b2190e317569722a97381079c10e911d05968a91a785b924bf51cdc5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.160/marfa-0.0.160-linux-aarch64.tar.gz"
      sha256 "eec55a10bd5630f31994c1bea07424fd8ec2d6bd4611466e2f4e2af684d062db"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.160/marfa-0.0.160-linux-x86_64.tar.gz"
      sha256 "c325ccdc2d04462ad55a94907c5fea8dfcec8f5a0c12cf2a9d50604795495c9d"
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
