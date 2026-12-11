class Stratactl < Formula
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"
  version "1.3.0"

  on_macos do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.3.0/stratactl-1.3.0-darwin-arm64.tar.gz"
      sha256 "cda12f4764c99d0e450495b4fd860512118a13939b306bf0a769e2db5c84177f"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.3.0/stratactl-1.3.0-darwin-amd64.tar.gz"
      sha256 "89fd243ddc1b25a488f44190c49f8039ee770ba154f6c51750d07d46c6514d10"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.3.0/stratactl-1.3.0-linux-arm64.tar.gz"
      sha256 "1c039eab696a65bb53a47728ee897b2a1831f0f22ad13e71b43a2c39e00116dd"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.3.0/stratactl-1.3.0-linux-amd64.tar.gz"
      sha256 "740aea8e2cb1c6208dc8e7e994780cacc72c3da75a5d54135e0c0c5b8d054dcb"
    end
  end

  def install
    bin.install "stratactl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stratactl --version")
  end
end
