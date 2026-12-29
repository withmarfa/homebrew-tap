# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.187/marfa-0.0.187-darwin-arm64.tar.gz"
      sha256 "9baa0e3b023e566f3745a54963c7afa3adbdabab9de4ae01e3819567ca4f586a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.187/marfa-0.0.187-linux-aarch64.tar.gz"
      sha256 "ef6fb6acb629767b9f33bb11cc8ed0d492565564af58bc24ccffbc16eb00ad97"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.187/marfa-0.0.187-linux-x86_64.tar.gz"
      sha256 "b1c68da1c84b3029d098abdaa1ae7500307cc760149b49a0519397bff5d7016e"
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
