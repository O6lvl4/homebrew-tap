class Wyvec < Formula
  desc "Compiler for Wyve, a small language with performance contracts that are proven"
  homepage "https://github.com/O6lvl4/wyve"
  version "0.1.0"
  license "Apache-2.0" => { with: "LLVM-exception" }

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/O6lvl4/wyve/releases/download/v0.1.0/wyvec-macos-arm64.tar.xz"
      sha256 "f5ebd2411f71969f33efa8be14e70ee106faf45033a3ec76874993702a6540b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/O6lvl4/wyve/releases/download/v0.1.0/wyvec-linux-arm64.tar.xz"
      sha256 "e31d6778898cffc5b0692a8085b11457f6c1a95d170b7ae5859fbaaf60904db4"
    end
    on_intel do
      url "https://github.com/O6lvl4/wyve/releases/download/v0.1.0/wyvec-linux-x86_64.tar.xz"
      sha256 "daf9cec26bfa9a47ea9c414079c1c66b57a36dcf4e546804509f6434050d4608"
    end
  end

  def install
    bin.install "wyvec"
    pkgshare.install "licenses"
  end

  def caveats
    <<~EOS
      wyvec compiles with the system's clang: 18 or later, or Apple's 17.
      If yours has another name, set WYVE_CLANG to it.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wyvec --version")
    (testpath/"hello.wyv").write <<~WYV
      int main(void) { WYVLog(@"hello"); return 0; }
    WYV
    assert_match "define", shell_output("#{bin}/wyvec build hello.wyv")
  end
end
