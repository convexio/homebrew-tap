class Stratactl < Formula
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"
  version "1.0.0-rc.7"

  on_macos do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.0.0-rc.7/stratactl-1.0.0-rc.7-darwin-arm64.tar.gz"
      sha256 "dc363b2791411781f68fbab65714ebff3744c3e6f071c4a416fa8bb8538d2b1c"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.0.0-rc.7/stratactl-1.0.0-rc.7-darwin-amd64.tar.gz"
      sha256 "a3515cba30070c06e36a71becca136bbf49b2d6b5b61f86ee87f172ebfe3bd5f"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.0.0-rc.7/stratactl-1.0.0-rc.7-linux-arm64.tar.gz"
      sha256 "8a404043960ec3f67c032e7cf1ed5f3f8457049913b0fc301fc458d0da3b3de8"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.0.0-rc.7/stratactl-1.0.0-rc.7-linux-amd64.tar.gz"
      sha256 "ea805bb8b21e384909398e4e8326bcc1a027f428b27a9609c9957357f14e24b5"
    end
  end

  def install
    bin.install "stratactl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stratactl --version")
  end
end
