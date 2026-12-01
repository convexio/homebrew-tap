class Stratactl < Formula
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"
  version "1.0.0-rc.12"

  on_macos do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.0.0-rc.12/stratactl-1.0.0-rc.12-darwin-arm64.tar.gz"
      sha256 "67406f6ff502bd4e197b201acd6d06cd99277a6b31eaa3434cedbcac368eec41"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.0.0-rc.12/stratactl-1.0.0-rc.12-darwin-amd64.tar.gz"
      sha256 "9d80db3b5dcc2a00af7564ba4aabbbf632e82fb7df87d46f3c2b30b286f682f0"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.0.0-rc.12/stratactl-1.0.0-rc.12-linux-arm64.tar.gz"
      sha256 "efdabd0464bbf0cccb627846ea5f8ecb930fe5d40eb9f7eb3ec1019754f86db3"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.0.0-rc.12/stratactl-1.0.0-rc.12-linux-amd64.tar.gz"
      sha256 "3184f4153583c9a125ee3881a39546b8e9789df9d8964e3cc5724b2b738fb75b"
    end
  end

  def install
    bin.install "stratactl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stratactl --version")
  end
end
