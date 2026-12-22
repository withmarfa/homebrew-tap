# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.165/marfa-0.0.165-darwin-arm64.tar.gz"
      sha256 "e858c2ab12c016c86d70131aab608e48380a2362863fa6a522a18edbd97a73a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.165/marfa-0.0.165-linux-aarch64.tar.gz"
      sha256 "15dc1035be4a317dac1dca68979d839e1906b387e8de9e8c0d5c5924cd7d6288"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.165/marfa-0.0.165-linux-x86_64.tar.gz"
      sha256 "f6440f83ae45e38a527fac215dec173fe320e66c211ed5d0ea1d19d29c424055"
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
