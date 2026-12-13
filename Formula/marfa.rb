# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.149/marfa-0.0.149-darwin-arm64.tar.gz"
      sha256 "c0c6074dba6bb1f1722a61278eb64430c740362024d6a0fd7039819e761f0282"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.149/marfa-0.0.149-linux-aarch64.tar.gz"
      sha256 "2e01d0c3082a95c38e0ff0cdf79e8f6122944f9b99442fa382df50b09b443dd8"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.149/marfa-0.0.149-linux-x86_64.tar.gz"
      sha256 "cc787fcfdb3ebe521cbb928f9c9b3850eaf07aa747b4d09d901b9a7d22bf3d20"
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
