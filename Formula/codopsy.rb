class Codopsy < Formula
  desc "AST-level code quality analyzer for 35 languages with 182 lint rules"
  homepage "https://github.com/O6lvl4/codopsy"
  version "2.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/O6lvl4/codopsy/releases/download/v2.4.0/codopsy-aarch64-apple-darwin.tar.gz"
      sha256 "b2225fbf1627dc444b565e1e67946da1755383b2c394431a2d2f993f7ede57ea"
    end
    on_intel do
      url "https://github.com/O6lvl4/codopsy/releases/download/v2.4.0/codopsy-x86_64-apple-darwin.tar.gz"
      sha256 "16d988d45c29cd6bd1c9ad8b559d0bdfbaa02e4e24f03f154ed7f5c67aeed7f2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/O6lvl4/codopsy/releases/download/v2.4.0/codopsy-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e8f6940c0c2bd3d6ac91d1303b5155451886e38f6fbb5f489762c3fe5b70bb37"
    end
  end

  def install
    bin.install "codopsy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codopsy --version")
  end
end
