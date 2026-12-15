class Hacopa < Formula
  desc "Terminal project tracker for people and their coding agents"
  homepage "https://github.com/nazariitaran/hacopa"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/nazariitaran/hacopa/releases/download/v1.0.0/hacopa-darwin-arm64.tar.gz"
      sha256 "eed9e8b2c78ff7221a29d49f4580f6bafaaac85edc8f9da5d76d6fe829425435"
    end
    on_intel do
      url "https://github.com/nazariitaran/hacopa/releases/download/v1.0.0/hacopa-darwin-x64.tar.gz"
      sha256 "511c3c25bfcb9418a75567e262b6decadb6cbf5110460abe58a6dba0af26c77c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nazariitaran/hacopa/releases/download/v1.0.0/hacopa-linux-arm64.tar.gz"
      sha256 "0def175c4949ed11e267b7ad9ffde9f56be0403997654f30bf1070ae6f10a808"
    end
    on_intel do
      url "https://github.com/nazariitaran/hacopa/releases/download/v1.0.0/hacopa-linux-x64.tar.gz"
      sha256 "75dac16d94a0cbb06dcba8076eeced4c2ff2593d2a9ed299348f9157ce488c0b"
    end
  end

  def install
    bin.install "hacopa"
  end

  def caveats
    <<~EOS
      hacopa keeps its data in ~/.hacopa, or in the folder HACOPA_HOME names.
      brew uninstall hacopa leaves that folder in place.

      To let your coding agents use hacopa, answer the question the TUI asks
      the first time it opens, or run:
        hacopa skill install
      Before brew uninstall hacopa, hacopa skill remove takes it out again.

      Every release file is attested by hacopa's release workflow. To check one:
        gh attestation verify <file> --repo nazariitaran/hacopa
    EOS
  end

  test do
    ENV["HACOPA_HOME"] = (testpath/"data").to_s
    assert_equal version.to_s, shell_output("#{bin}/hacopa --version").strip
    system bin/"hacopa", "init", "--name", "brew-test"
    system bin/"hacopa", "ticket", "create", "--title", "Brew test ticket"
    assert_match "Brew test ticket", shell_output("#{bin}/hacopa ticket list --json")
  end
end
