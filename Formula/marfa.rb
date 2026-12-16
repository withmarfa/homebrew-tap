# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.154/marfa-0.0.154-darwin-arm64.tar.gz"
      sha256 "f96cc05ca69fba73cdff5574cf6551554da765866af6e196f24f86b7b53d521d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.154/marfa-0.0.154-linux-aarch64.tar.gz"
      sha256 "e7c1d381937bc44a44a61afc46f633505c818d79577afcad71a795a951d0078c"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.154/marfa-0.0.154-linux-x86_64.tar.gz"
      sha256 "99a45ecf4c463390d9358a2dfe0d440ec33ae40f2382e969b6fde9f957f4213a"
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
