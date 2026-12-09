# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.140/marfa-0.0.140-darwin-arm64.tar.gz"
      sha256 "4eba6d33b67282a16ad5c760422b6c6d9cd3765cda1d820185ba58dc9a1a932f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.140/marfa-0.0.140-linux-aarch64.tar.gz"
      sha256 "7450a992d99a9c071a42c28b453860e8bc2588562eb6a2ccac31200251331182"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.140/marfa-0.0.140-linux-x86_64.tar.gz"
      sha256 "b684e57467fb6fa144fe6ac6e968169aa53d6e77691fbd448a0924502328ebb5"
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
