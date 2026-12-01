class Wordx < Formula
  desc "Pure-Rust, zero-dependency, surgical OOXML (.docx) engine for AI agents"
  homepage "https://wordx.readthedocs.io/"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/QianyeSu/WordX/releases/download/v#{version}/wordx-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "69f1b2fc9bbf1dab05d7f1b8cba3a005718424a55403b2a7659b80fe5542516a"
    end
    on_intel do
      url "https://github.com/QianyeSu/WordX/releases/download/v#{version}/wordx-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "c705b26c60acb2da8021e0cf9b6c95a5bf0fa6acc61ef45ac74a88e70d0523a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/QianyeSu/WordX/releases/download/v#{version}/wordx-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "15df85efdd8c29976cab983736e905342d1b9850cd3d80eec7148da25249c9ab"
    end
    on_intel do
      url "https://github.com/QianyeSu/WordX/releases/download/v#{version}/wordx-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9202e135a39863b0cc473fac14f0ed50a782a1b7a00aeb94340e58b0cffd015b"
    end
  end

  def install
    bin.install "wordx"
  end

  test do
    assert_match "wordx #{version}", shell_output("#{bin}/wordx --version")
  end
end
