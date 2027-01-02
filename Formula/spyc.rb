class Spyc < Formula
  desc "Terminal workspace for coding agents, built around a shared file commander"
  homepage "https://github.com/Tripstack-Corp/spyc"
  version "3.1.0"
  license "BSD-3-Clause"

  # `brew install --HEAD spyc` builds the CURRENT stream (main) from source.
  head do
    url "https://github.com/Tripstack-Corp/spyc.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/Tripstack-Corp/spyc/releases/download/v#{version}/spyc-v#{version}-macos-aarch64.tar.gz"
      sha256 "bfd4e4fd4355efa5653ba12fd69250b5dc4606f7feba1e6d2afebb15f0cb67de"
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
      sha256 "414c393ccda8a54a621613fe0eb3e407fb1859b51d25d4647beff830a8c8ba7e"
    end
    on_arm do
      url "https://github.com/Tripstack-Corp/spyc/releases/download/v#{version}/spyc-v#{version}-linux-aarch64.tar.gz"
      sha256 "ae5b54a6b47a3cdb9653772d25d80de555be246f826c966ce0bd22895be1cb7f"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "spyc"
      bin.install "spyc-jar" if version >= "3.0.0"
      (lib/"spyc").install "lib/spyc/targets" if version >= "3.1.0"
    end
  end

  test do
    assert_match(/\d+\.\d+\.\d+/, shell_output("#{bin}/spyc --version"))
  end
end
