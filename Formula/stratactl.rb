class Stratactl < Formula
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"
  version "1.5.1"

  on_macos do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.5.1/stratactl-1.5.1-darwin-arm64.tar.gz"
      sha256 "70162eaa345274aee5de98e87e212ea6efc4bea93485d04212bf3be54883ab0c"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.5.1/stratactl-1.5.1-darwin-amd64.tar.gz"
      sha256 "21a003981a2196065e8cab4fe6edd6bb24dff8090d769a964b6922760bd2884c"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.5.1/stratactl-1.5.1-linux-arm64.tar.gz"
      sha256 "ad719ae7c6e021cba0eff9b7fb823f12ab1b6cf24d4c86af13cc3a93a45aff94"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.5.1/stratactl-1.5.1-linux-amd64.tar.gz"
      sha256 "2af29f4492450feb3700604e80b3367eef3c765a8089d27c812c7bf37453e42d"
    end
  end

  def install
    bin.install "stratactl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stratactl --version")
  end
end
