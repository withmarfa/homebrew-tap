# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.142/marfa-0.0.142-darwin-arm64.tar.gz"
      sha256 "c4678ba40e41c93fbccc9f927fd9eeea18243a170b59e1f5f00ebb119ea693b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.142/marfa-0.0.142-linux-aarch64.tar.gz"
      sha256 "188af46ecaad1e4fc6fe5c632170e5b5b00e1dfc73aae86ab31771fb3bd7c17f"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.142/marfa-0.0.142-linux-x86_64.tar.gz"
      sha256 "21508a574ce4a1ce42ffc1e8aa25a60a17934b07aae7a49d1294cae0aa662a27"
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
