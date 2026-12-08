class Stratactl < Formula
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"
  version "1.1.0"

  on_macos do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.1.0/stratactl-1.1.0-darwin-arm64.tar.gz"
      sha256 "c3cdb5c8ff18b65eb36e65f01c7a880bd178520fc4b4db66ecec61bbad34a43b"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.1.0/stratactl-1.1.0-darwin-amd64.tar.gz"
      sha256 "f1189c4349645aa333e249d8a5920fbebd0d5735936d0162da60d3a14cffdb4c"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.1.0/stratactl-1.1.0-linux-arm64.tar.gz"
      sha256 "083f8f81023b2faee14167b4788169931d5bf8793ae66ba20e819dc47a3bb7d9"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.1.0/stratactl-1.1.0-linux-amd64.tar.gz"
      sha256 "5bf35db9c8b7c37bb0c97121dc1c99663ae1df1eb0a9ca485326a4d03644b1d6"
    end
  end

  def install
    bin.install "stratactl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stratactl --version")
  end
end
