# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.162/marfa-0.0.162-darwin-arm64.tar.gz"
      sha256 "9dcbb8eaa6e88712a4d9203016379d2c46195181f70ddc7a63edc02ca90d1649"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.162/marfa-0.0.162-linux-aarch64.tar.gz"
      sha256 "bed576d565675b5ba3dc41a22897ecc32930ac40b3b9b35539b875023e5ff77b"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.162/marfa-0.0.162-linux-x86_64.tar.gz"
      sha256 "6176b472e599205f81b452cf52048de3acf50810ffa94aed66bde54d9cbca2f8"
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
