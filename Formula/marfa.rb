# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.150/marfa-0.0.150-darwin-arm64.tar.gz"
      sha256 "24683daa07ca38dc9d69cb6ae3ebe925ec22bf93be6c35789f94d65a65ca3bb0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.150/marfa-0.0.150-linux-aarch64.tar.gz"
      sha256 "067c4148218254f896c2cee8ae5bb6508f4d8d93bb7a6ad391969b662b4c2d78"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.150/marfa-0.0.150-linux-x86_64.tar.gz"
      sha256 "0c8849b0d72e68e073c9b2d2c6ee299cd6ed63549b260f150b5a4cf2f79e87d8"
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
