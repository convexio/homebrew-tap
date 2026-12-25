class StrataplaneAgent < Formula
  desc "Synthetic test runner for Strataplane"
  homepage "https://strataplane.com"
  version "1.10.0"
  license "LicenseRef-Proprietary"

  on_macos do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.10.0/strataplane-agent-1.10.0-darwin-arm64.tar.gz"
      sha256 "b62a0c3937c6ee0dd25228423ab0f7f9b5262fd1ae6c8a6f81798091b1430e2e"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.10.0/strataplane-agent-1.10.0-darwin-amd64.tar.gz"
      sha256 "a639bb00130dc2427a5fc62205ece41e789b2fc414a33366ae98cd9a7a9751c5"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.10.0/strataplane-agent-1.10.0-linux-arm64.tar.gz"
      sha256 "fde8aab2a6fd70698d71120339b7135bcceb45d81c7fa4158ff8b4719c2bb21b"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.10.0/strataplane-agent-1.10.0-linux-amd64.tar.gz"
      sha256 "b9272d434b63967b309d60e4ba792d5dc7d9e8fd54b5b24d41aaecb1521df07b"
    end
  end

  def install
    bin.install "strataplane-agent"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/strataplane-agent --version")
  end
end
