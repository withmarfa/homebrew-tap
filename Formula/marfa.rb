# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.124/marfa-0.0.124-darwin-arm64.tar.gz"
      sha256 "a6644132a91fea771ea0de7f82e28bb1c0bda9dc406b5d75b8f1bb2ff18c91ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.124/marfa-0.0.124-linux-aarch64.tar.gz"
      sha256 "48fbeae4b790a5356b90c3685b48df65f46781523e286fcb98bd811075558879"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.124/marfa-0.0.124-linux-x86_64.tar.gz"
      sha256 "5fcf179467307ef97d711f1ab1d5c20fecbfe900871634b455887fe670619581"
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
