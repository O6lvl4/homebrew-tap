class Codopsy < Formula
  desc "AST-level code quality analyzer for 35 languages with 182 lint rules"
  homepage "https://github.com/O6lvl4/codopsy"
  version "2.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/O6lvl4/codopsy/releases/download/v2.4.1/codopsy-aarch64-apple-darwin.tar.gz"
      sha256 "6152f71424c8e8e21fe558bd9933dbfcae86caf64b7ed7b02257fd76a4f21b81"
    end
    on_intel do
      url "https://github.com/O6lvl4/codopsy/releases/download/v2.4.1/codopsy-x86_64-apple-darwin.tar.gz"
      sha256 "3d2396fb00dc2e67134e3b1f43badd2994a7bd9045087c66b0a51c1c128d9e04"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/O6lvl4/codopsy/releases/download/v2.4.1/codopsy-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f61eb9cd5a1304646ffa4a3c9c9339a4910b42054cb25b579b0cdc34f1eb2acd"
    end
  end

  def install
    bin.install "codopsy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codopsy --version")
  end
end
