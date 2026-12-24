class Spyc < Formula
  desc "Terminal workspace for coding agents, built around a shared file commander"
  homepage "https://github.com/Tripstack-Corp/spyc"
  version "3.0.0"
  license "BSD-3-Clause"

  # `brew install --HEAD spyc` builds the CURRENT stream (main) from source.
  head do
    url "https://github.com/Tripstack-Corp/spyc.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/Tripstack-Corp/spyc/releases/download/v#{version}/spyc-v#{version}-macos-aarch64.tar.gz"
      sha256 "ffb511a9935f7ea1d0d0fa92e215a3b3191b5128b2d575e211753d72bb78c1e9"
      depends_on macos: :ventura
    end
    on_intel do
      # The last release built for Intel Macs: homebrew.yml in spyc leaves it as it is.
      version "2.4.1"
      url "https://github.com/Tripstack-Corp/spyc/releases/download/v#{version}/spyc-v#{version}-macos-universal.tar.gz"
      sha256 "f7afe9bb2b5c8070a97df60c6697ea2d0fcb475c5c14a869ffa9710471fe7f08"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Tripstack-Corp/spyc/releases/download/v#{version}/spyc-v#{version}-linux-x86_64.tar.gz"
      sha256 "80c34fdcc0c92f634b6e9b17e718d8d29ed85db5f141c59231cd069551b92279"
    end
    on_arm do
      url "https://github.com/Tripstack-Corp/spyc/releases/download/v#{version}/spyc-v#{version}-linux-aarch64.tar.gz"
      sha256 "bd7160095de00bb55c68a452017c007aec126d059f079e0b1d9928b2e45ee2e7"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "spyc"
      bin.install "spyc-jar" if version >= "3.0.0"
    end
  end

  test do
    assert_match(/\d+\.\d+\.\d+/, shell_output("#{bin}/spyc --version"))
  end
end
