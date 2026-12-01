class Wordx < Formula
  desc "Pure-Rust, zero-dependency, surgical OOXML (.docx) engine for AI agents"
  homepage "https://wordx.readthedocs.io/"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/QianyeSu/WordX/releases/download/v#{version}/wordx-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "2e0668ce00779e2283199a503c50bf6b2091108aaac56eac81275887112b3d3c"
    end
    on_intel do
      url "https://github.com/QianyeSu/WordX/releases/download/v#{version}/wordx-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "0d7be9d9ac104cde5eeabc8e24714c7f5fe32d6b572cfd71b48aee0543f813cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/QianyeSu/WordX/releases/download/v#{version}/wordx-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dcaf2fd9f7fb088c48f94058da64f5ecf29960cd66b3fa652b797a5379c766b7"
    end
    on_intel do
      url "https://github.com/QianyeSu/WordX/releases/download/v#{version}/wordx-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6e643718b86281df4000403ed9cfb42d9d591e4039031a30f8d211d09bf6a233"
    end
  end

  def install
    bin.install "wordx"
  end

  test do
    assert_match "wordx #{version}", shell_output("#{bin}/wordx --version")
  end
end
