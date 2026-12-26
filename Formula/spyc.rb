class Spyc < Formula
  desc "Terminal workspace for coding agents, built around a shared file commander"
  homepage "https://github.com/Tripstack-Corp/spyc"
  version "3.0.2"
  license "BSD-3-Clause"

  # `brew install --HEAD spyc` builds the CURRENT stream (main) from source.
  head do
    url "https://github.com/Tripstack-Corp/spyc.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/Tripstack-Corp/spyc/releases/download/v#{version}/spyc-v#{version}-macos-aarch64.tar.gz"
      sha256 "cfd73dca039c5242cfea56a48b4cff7da3bcca7af65f3eaf1335d7a7a194b990"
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
      sha256 "5cf75d1d8bc00b1d77245c050d02f596234c52014807cc0b23e3958069c2d803"
    end
    on_arm do
      url "https://github.com/Tripstack-Corp/spyc/releases/download/v#{version}/spyc-v#{version}-linux-aarch64.tar.gz"
      sha256 "3fad5f593cddcac7da30f5217f00c549c81ce835c9cabb3cd9f68745c7d9b9ea"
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
