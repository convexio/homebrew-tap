class Stratactl < Formula
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"
  version "1.4.0"

  on_macos do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.4.0/stratactl-1.4.0-darwin-arm64.tar.gz"
      sha256 "b947f094822e4c7fb9da907a1b4ce86166df603dc2a6058c8e4eb05baed0d6b7"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.4.0/stratactl-1.4.0-darwin-amd64.tar.gz"
      sha256 "6699120811f1c1a8937e262f2b86046f3f32eeb1adf380b85489cdb1b8ef37b0"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.4.0/stratactl-1.4.0-linux-arm64.tar.gz"
      sha256 "d5f884b9659409636f6b194a5bf4bddc545ed9e3f198910a6fc647dbee647735"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.4.0/stratactl-1.4.0-linux-amd64.tar.gz"
      sha256 "108ea500eba321742baa815d6313a3b415f10472ef86034ed9d28f558c44406d"
    end
  end

  def install
    bin.install "stratactl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stratactl --version")
  end
end
