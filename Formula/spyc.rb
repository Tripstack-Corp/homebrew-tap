class Spyc < Formula
  desc "Terminal workspace for coding agents, built around a shared file commander"
  homepage "https://github.com/Tripstack-Corp/spyc"
  version "2.4.1"
  license "BSD-3-Clause"

  # `brew install --HEAD spyc` builds the CURRENT stream (main) from source.
  head do
    url "https://github.com/Tripstack-Corp/spyc.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    # One universal binary (arm64 + x86_64) serves both Macs. Both arch blocks
    # name it because `on_macos` itself may not carry a url/sha256 (brew audit).
    on_arm do
      url "https://github.com/Tripstack-Corp/spyc/releases/download/v#{version}/spyc-v#{version}-macos-universal.tar.gz"
      sha256 "f7afe9bb2b5c8070a97df60c6697ea2d0fcb475c5c14a869ffa9710471fe7f08"
    end
    on_intel do
      url "https://github.com/Tripstack-Corp/spyc/releases/download/v#{version}/spyc-v#{version}-macos-universal.tar.gz"
      sha256 "f7afe9bb2b5c8070a97df60c6697ea2d0fcb475c5c14a869ffa9710471fe7f08"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Tripstack-Corp/spyc/releases/download/v#{version}/spyc-v#{version}-linux-x86_64.tar.gz"
      sha256 "bced0aa8f2ab65d1f27ac53d2f6b75cdd86f94920059bc9c8e255e1ed74fbe5d"
    end
    on_arm do
      url "https://github.com/Tripstack-Corp/spyc/releases/download/v#{version}/spyc-v#{version}-linux-aarch64.tar.gz"
      sha256 "cc3c6f3f0fccbd3ca130f27a76d06adcf1a625cf125d8670afe3991434694e9a"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "spyc"
    end
  end

  test do
    assert_match(/\d+\.\d+\.\d+/, shell_output("#{bin}/spyc --version"))
  end
end
