class Stratactl < Formula
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"
  version "1.6.0"

  on_macos do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.6.0/stratactl-1.6.0-darwin-arm64.tar.gz"
      sha256 "c2211f0f2b020eb92566c63930e5e074b0bef181925b330d0b76f62c6e172316"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.6.0/stratactl-1.6.0-darwin-amd64.tar.gz"
      sha256 "f7b1dbe45abfa3ea6bf22a6fe74452b91e57895198f8376fc63b3c60ed7e5195"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.6.0/stratactl-1.6.0-linux-arm64.tar.gz"
      sha256 "d269e33083245720007f6bf696d1d4ee6ed3775596a2c7d31e2ed41b383b319f"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.6.0/stratactl-1.6.0-linux-amd64.tar.gz"
      sha256 "57dfd31a1d9502ccff90189dccbeb541ac8bc5ab7f22b2a9d60b989e1f2b29f3"
    end
  end

  def install
    bin.install "stratactl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stratactl --version")
  end
end
