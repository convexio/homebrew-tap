class StrataplaneAgent < Formula
  desc "Synthetic test runner for Strataplane"
  homepage "https://strataplane.com"
  version "1.11.0"
  license "LicenseRef-Proprietary"

  on_macos do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.11.0/strataplane-agent-1.11.0-darwin-arm64.tar.gz"
      sha256 "ad92333d8b71ad9e48fb4256508c9c3958f5eb7bef9e7914f129607e6b1b978c"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.11.0/strataplane-agent-1.11.0-darwin-amd64.tar.gz"
      sha256 "1d2e6ed4e9b3438a38c51933f80630d836f9a2dcdd7482132ca21c3879f7ad22"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.11.0/strataplane-agent-1.11.0-linux-arm64.tar.gz"
      sha256 "061900d16c7804386b7e1da49f52222ad207fa312d81a5c742f5bae8878d12f3"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.11.0/strataplane-agent-1.11.0-linux-amd64.tar.gz"
      sha256 "cdc68c0b5d52911ea366c6dd8e99bbd957ae1a5a721a9c89e4efb0fa897e6edc"
    end
  end

  def install
    bin.install "strataplane-agent"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/strataplane-agent --version")
  end
end
