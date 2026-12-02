class Stratactl < Formula
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"
  version "1.0.0"

  on_macos do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.0.0/stratactl-1.0.0-darwin-arm64.tar.gz"
      sha256 "f5b43719e0c965564b26ec46788c8855cea608ded9c20a54615b3691542c2580"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.0.0/stratactl-1.0.0-darwin-amd64.tar.gz"
      sha256 "3a082bc399ace7db151b5a5fb645c6b4f1f7e3a6cd01b1a38a8087c4b90dd9be"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.0.0/stratactl-1.0.0-linux-arm64.tar.gz"
      sha256 "4d5783954c765239e88bae8e761de8636a7ea1fa8b3afa0efdbee590671f6e46"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.0.0/stratactl-1.0.0-linux-amd64.tar.gz"
      sha256 "2697604540cddf49eb9f36db2af4a0c807f6eaa494cbcd7e5c48671e241cae91"
    end
  end

  def install
    bin.install "stratactl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stratactl --version")
  end
end
