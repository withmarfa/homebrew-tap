# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.197/marfa-0.0.197-darwin-arm64.tar.gz"
      sha256 "2db8558754bcfe506a8e8a120d2557f42828bd2c4cf4afb0a4c7f7c92f5e516d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.197/marfa-0.0.197-linux-aarch64.tar.gz"
      sha256 "45daa7352e86fce42ebe2a5a09b88c195537f4be878eacfad5d20afb4dfeb10f"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.197/marfa-0.0.197-linux-x86_64.tar.gz"
      sha256 "2003f69010e9df6581c2d5bce1411b5fc401e805a7e67dd37959bdc8428d32a2"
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
