class Wordx < Formula
  desc "Pure-Rust, zero-dependency, surgical OOXML (.docx) engine for AI agents"
  homepage "https://wordx.readthedocs.io/"
  version "0.1.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/QianyeSu/WordX/releases/download/v#{version}/wordx-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "e87446ae8caba49453a9229b724cdaec467c89f56180cda4e4c8b36c085170ca"
    end
    on_intel do
      url "https://github.com/QianyeSu/WordX/releases/download/v#{version}/wordx-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "5ea207d0b47a34467d0567b3218fa700177adf99aa400c0ee04dfc0e84e49fb1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/QianyeSu/WordX/releases/download/v#{version}/wordx-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b546393625ff9e101cc51e1aba8da5d34331ca4370b89a34f482a017de4db22e"
    end
    on_intel do
      url "https://github.com/QianyeSu/WordX/releases/download/v#{version}/wordx-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0c099cd33896d46b4d27f5811bb137409450ff3965ab8d91f7bb801c9628ffde"
    end
  end

  def install
    bin.install "wordx"
  end

  test do
    assert_match "wordx #{version}", shell_output("#{bin}/wordx --version")
  end
end
