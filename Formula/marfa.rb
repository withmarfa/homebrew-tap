# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.192/marfa-0.0.192-darwin-arm64.tar.gz"
      sha256 "9330438c6027389a3d6f7cf0491d637f070722cb68c60254916a5f7fee53ac36"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.192/marfa-0.0.192-linux-aarch64.tar.gz"
      sha256 "f84efa0bafcd3d47eff27612d5987df3b1449cc61d938485cfd397ed8d23d029"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.192/marfa-0.0.192-linux-x86_64.tar.gz"
      sha256 "9034a6371bfc85259d836ae730a78a68eae7fd737b38345c046971909ab308e3"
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
