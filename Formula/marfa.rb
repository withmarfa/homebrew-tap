# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.186/marfa-0.0.186-darwin-arm64.tar.gz"
      sha256 "d233c3aa1b6a6c4850fcc95f4e331b868bde0793441463baa2b6f1e7b8cf65da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.186/marfa-0.0.186-linux-aarch64.tar.gz"
      sha256 "e18099d120a182003e255b562b374537155b2cb37ed8c246f5da01f332bda2cb"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.186/marfa-0.0.186-linux-x86_64.tar.gz"
      sha256 "062d48036623fcb6ec903f1c9f9f22eb463e09195e7eafde2d099f169ac7108f"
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
