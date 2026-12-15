class Stratactl < Formula
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"
  version "1.5.0"

  on_macos do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.5.0/stratactl-1.5.0-darwin-arm64.tar.gz"
      sha256 "d53e2585784458640719feb25168e6f095ccfc1430f78d42aecb92e26261e0ff"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.5.0/stratactl-1.5.0-darwin-amd64.tar.gz"
      sha256 "3cabfb90c1a46a32fe2ad5bb88721e04c87a94f5db92e68a80a503e6cc833213"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.5.0/stratactl-1.5.0-linux-arm64.tar.gz"
      sha256 "28a0a27b349c841d66deb2078c4430571c76fa14b7239875cb759c9c71864f8f"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.5.0/stratactl-1.5.0-linux-amd64.tar.gz"
      sha256 "3a8412e25cd1dc9b4720c13299f21b6cb3f05f543a84e8a956c0286a5df86d34"
    end
  end

  def install
    bin.install "stratactl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stratactl --version")
  end
end
