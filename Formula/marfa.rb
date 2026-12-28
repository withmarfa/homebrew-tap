# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.182/marfa-0.0.182-darwin-arm64.tar.gz"
      sha256 "4317b160e4fb5d923c08c3847c15b62a96cefa67ed087dcc9bf8dbb0f547ac5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.182/marfa-0.0.182-linux-aarch64.tar.gz"
      sha256 "7d57e6e3b5ecd950786685476dd43766fa44e68cb030bbe9c49c3d5a36128c43"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.182/marfa-0.0.182-linux-x86_64.tar.gz"
      sha256 "ad11f3be9234c6c15e423c50c4c8b4d3e17ecdd65fd40f6cb55879883f8a7eed"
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
