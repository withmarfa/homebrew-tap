# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.166/marfa-0.0.166-darwin-arm64.tar.gz"
      sha256 "17450bbeb936a997453da446d2c55eda994cfd3f2111c330900e28e2b12997f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.166/marfa-0.0.166-linux-aarch64.tar.gz"
      sha256 "41ad39a33e05e926c55f69fdde2a64ad35ec0088d37e00e984349d416249782c"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.166/marfa-0.0.166-linux-x86_64.tar.gz"
      sha256 "194816ff07dcb4d799b9a4af7419ca85ff356ea6ce307a2283d97a7962b0f617"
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
