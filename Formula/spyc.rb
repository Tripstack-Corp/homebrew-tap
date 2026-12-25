class Spyc < Formula
  desc "Terminal workspace for coding agents, built around a shared file commander"
  homepage "https://github.com/Tripstack-Corp/spyc"
  version "3.0.1"
  license "BSD-3-Clause"

  # `brew install --HEAD spyc` builds the CURRENT stream (main) from source.
  head do
    url "https://github.com/Tripstack-Corp/spyc.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/Tripstack-Corp/spyc/releases/download/v#{version}/spyc-v#{version}-macos-aarch64.tar.gz"
      sha256 "e73352500184463b12f2ba1c8c621a354d4b1eca408d334080354a297ef441ee"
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
      sha256 "1aa02e993c7c8aaa0abb9241d9accd80fca6413e452a6a3cda705876a27e1e59"
    end
    on_arm do
      url "https://github.com/Tripstack-Corp/spyc/releases/download/v#{version}/spyc-v#{version}-linux-aarch64.tar.gz"
      sha256 "99915c55b7d4ecfa9889c21c50a27a21f939931d9379df9d4c54c7f59636db61"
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
