# Written by the release workflow of withmarfa/marfa from the release's
# checksum file. A change made here by hand is replaced by the next release.
class Marfa < Formula
  desc "Command-line interface and server for Marfa, a self-hosted personal data store"
  homepage "https://github.com/withmarfa/marfa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.153/marfa-0.0.153-darwin-arm64.tar.gz"
      sha256 "2f4f257764de1e618b17311a8e1f9b17f9728d8879b960f6a19bb8853695ea2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.153/marfa-0.0.153-linux-aarch64.tar.gz"
      sha256 "d246b4de7930783ba3d79af2fd6d5c90cb0ec5cb63221ff862db6f11e8b5f5e9"
    end
    on_intel do
      url "https://github.com/withmarfa/marfa/releases/download/v0.0.153/marfa-0.0.153-linux-x86_64.tar.gz"
      sha256 "b20926012a3e11148dd1665615e739f7709a3fb3d77a0dc1f54540aa4fbef535"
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
