# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.144/marfa-0.0.144-darwin-arm64.tar.gz"
      sha256 "65c16f8d72cd6c91df5f52b83d566c9112772788f636f84471afcceb6c1ecb85"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.144/marfa-0.0.144-linux-aarch64.tar.gz"
      sha256 "0b4840116a7341cdb8ec87d02d0eaf667fefbb0387507210224656853e4e8c71"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.144/marfa-0.0.144-linux-x86_64.tar.gz"
      sha256 "2a723d5acf8c41c28b65fc4022c6fafa1f39d974f06006fc49d427722ad690b0"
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
