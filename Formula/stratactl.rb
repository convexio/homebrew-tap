class Stratactl < Formula
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"
  version "1.8.0"

  on_macos do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.8.0/stratactl-1.8.0-darwin-arm64.tar.gz"
      sha256 "e7b60645df2e3f619fffcee5d6273de9a60d8791d30bc64e55c1ae5e5b0d0dd9"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.8.0/stratactl-1.8.0-darwin-amd64.tar.gz"
      sha256 "5bb07a52657fe357f3927b4aef294a33088f40a3df72ceacce34c143ac5845d7"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.8.0/stratactl-1.8.0-linux-arm64.tar.gz"
      sha256 "d6ecf4b4f89ec7bd4fcd793e0bfc6c83c5b2edcd64406a347ba021b0e0dbc8d6"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.8.0/stratactl-1.8.0-linux-amd64.tar.gz"
      sha256 "d3584a72d1070b830755592474e07c04c4f19a8082bd8a80442ceed77530b7c2"
    end
  end

  def install
    bin.install "stratactl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stratactl --version")
  end
end
