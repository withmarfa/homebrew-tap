# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.174/marfa-0.0.174-darwin-arm64.tar.gz"
      sha256 "3ab96c0497c519564f8e9ad93559a3cd42d6e316509a0d80800fd96b05175842"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.174/marfa-0.0.174-linux-aarch64.tar.gz"
      sha256 "d1158a25d995ebaced874fd02d5da9ae9216571db2de4d7ad49b958287191708"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.174/marfa-0.0.174-linux-x86_64.tar.gz"
      sha256 "6cf0f072520ea62569dc1e7ea0b100174ff6b5fa0d94a9b2422ff8c6f3c716eb"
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
