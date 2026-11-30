class Stratactl < Formula
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"
  version "1.0.0-rc.8"

  on_macos do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.0.0-rc.8/stratactl-1.0.0-rc.8-darwin-arm64.tar.gz"
      sha256 "68ad3fb4a6ce1e00e02d8e75b8962b55d61d79e4a168487019dae0fb80509b27"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.0.0-rc.8/stratactl-1.0.0-rc.8-darwin-amd64.tar.gz"
      sha256 "c7fa1865820fca96fadd786306b73dd432b3234fcac19dfbcf0eb6200a7b4e49"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.0.0-rc.8/stratactl-1.0.0-rc.8-linux-arm64.tar.gz"
      sha256 "f76899b40bcafdb55b4723484ce29fa386ef3cc46752e3fab35bd310641a0ae1"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.0.0-rc.8/stratactl-1.0.0-rc.8-linux-amd64.tar.gz"
      sha256 "2ddad5d355c8700829b1a515f00b3d6eddc0e435905cfc57a10f55d4477044f9"
    end
  end

  def install
    bin.install "stratactl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stratactl --version")
  end
end
