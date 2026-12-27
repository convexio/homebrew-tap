class StrataplaneAgent < Formula
  desc "Synthetic test runner for Strataplane"
  homepage "https://strataplane.com"
  version "1.12.0"
  license "LicenseRef-Proprietary"

  on_macos do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.12.0/strataplane-agent-1.12.0-darwin-arm64.tar.gz"
      sha256 "e0a6e5f191a592c2e583edc615d97992ffb22e53f2de12afdc539e630a97a169"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.12.0/strataplane-agent-1.12.0-darwin-amd64.tar.gz"
      sha256 "b24c9e7332866e3a1f46152e4dad06b616c3c0398d476b8706e659e46004cb0b"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.12.0/strataplane-agent-1.12.0-linux-arm64.tar.gz"
      sha256 "aebabb6f1cdc16df96e4e22d11ac58ec2cae02745d52d62e7f543c2cc1e88c8e"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.12.0/strataplane-agent-1.12.0-linux-amd64.tar.gz"
      sha256 "d4afcbef0d40bf896e3d19458fd7c79ff517c395cbac1f22879a19139cac72cf"
    end
  end

  def install
    bin.install "strataplane-agent"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/strataplane-agent --version")
  end
end
