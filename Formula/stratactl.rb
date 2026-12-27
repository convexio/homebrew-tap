class Stratactl < Formula
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"
  version "1.11.0"

  on_macos do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.11.0/stratactl-1.11.0-darwin-arm64.tar.gz"
      sha256 "a364851b8d29512cc83d35999d04e6b929aa0c6798d17d02d6fafdc58de6fe6b"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.11.0/stratactl-1.11.0-darwin-amd64.tar.gz"
      sha256 "bc8f320fcd69d4847b3d3b67c79b39caee92cbd3c22d71f787310118db8bccce"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.11.0/stratactl-1.11.0-linux-arm64.tar.gz"
      sha256 "53cd1cc144018a9d2ddbb8024fe7f5877e77aaaa3331e271a4e07783753ec2c2"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.11.0/stratactl-1.11.0-linux-amd64.tar.gz"
      sha256 "522f898a1bdc846ad80b716ad1298db33a0bcdec1da3bcade2abc7205c12cc7a"
    end
  end

  def install
    bin.install "stratactl"
    generate_completions_from_executable(bin/"stratactl", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stratactl --version")
  end
end
