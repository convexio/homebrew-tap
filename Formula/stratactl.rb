class Stratactl < Formula
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"
  version "1.7.0"

  on_macos do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.7.0/stratactl-1.7.0-darwin-arm64.tar.gz"
      sha256 "b2005b9c2c67167b7f7034af9d321620bb911f96d774a0cae51d5a27f7a36b4c"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.7.0/stratactl-1.7.0-darwin-amd64.tar.gz"
      sha256 "c6e3dc7dd29144e57ea65234a932c7f0b77dc071750a065b0239529ceb096b1f"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.7.0/stratactl-1.7.0-linux-arm64.tar.gz"
      sha256 "c5385c275831555b30f1cfcda6263fbb0d2cecfad0daf3efcbe5bd8c90c63b43"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.7.0/stratactl-1.7.0-linux-amd64.tar.gz"
      sha256 "23bbc47723dde14668e3c28eb30d5c5d3439078d73ab3b3aa40b676fae29854a"
    end
  end

  def install
    bin.install "stratactl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stratactl --version")
  end
end
