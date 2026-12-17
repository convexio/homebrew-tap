class Stratactl < Formula
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"
  version "1.6.1"

  on_macos do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.6.1/stratactl-1.6.1-darwin-arm64.tar.gz"
      sha256 "6a57a6e66504515bc601d4925ecdd035575a12ad084a8c4d2c08da1a79602977"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.6.1/stratactl-1.6.1-darwin-amd64.tar.gz"
      sha256 "d9fbdc6836d7255925478f929a18651ee6626d584b3cdad62213a1ab8f149726"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.6.1/stratactl-1.6.1-linux-arm64.tar.gz"
      sha256 "8c9a1f68eaaa5d9fd2f5f43a9e3032e6bbde1ed3ecad3945134948ffd7c49c3c"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.6.1/stratactl-1.6.1-linux-amd64.tar.gz"
      sha256 "326d2c34b277f682f4ec8eaccf4dea6bcff9e5c4e76aef586da9c54e6988804a"
    end
  end

  def install
    bin.install "stratactl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stratactl --version")
  end
end
