class Stratactl < Formula
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"
  version "1.2.0"

  on_macos do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.2.0/stratactl-1.2.0-darwin-arm64.tar.gz"
      sha256 "16755d8768f1164a1c5670190fd494a799d3e3c0f1cb197f31e95e2c30732b03"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.2.0/stratactl-1.2.0-darwin-amd64.tar.gz"
      sha256 "eb066059b28c19d29c8fd795ccf5cb2bda764eecc6659be6c8d7d22a7701a5ad"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.2.0/stratactl-1.2.0-linux-arm64.tar.gz"
      sha256 "8f389d3e25fa9f2e5c76b98e44e1e30d09aff3a0ccfb78e8feb7a34e611d029c"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.2.0/stratactl-1.2.0-linux-amd64.tar.gz"
      sha256 "a5ee7aec1862118df1b40417311cad71a837231483bcf3f8cf440b5f8644d8ac"
    end
  end

  def install
    bin.install "stratactl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stratactl --version")
  end
end
