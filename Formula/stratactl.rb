class Stratactl < Formula
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"
  version "1.9.0"

  on_macos do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.9.0/stratactl-1.9.0-darwin-arm64.tar.gz"
      sha256 "b4478fa53988498f9f9ba3370506c40d9d7dd961e1306308367e0d97ab796c2e"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.9.0/stratactl-1.9.0-darwin-amd64.tar.gz"
      sha256 "956fed0b7aab333be997a63c2ae8f9b6f6463f21d269efe34fd3286e30879190"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.9.0/stratactl-1.9.0-linux-arm64.tar.gz"
      sha256 "3e1d52f666e1919ee79a83badbabd73c10e46ec4b980f6628b3b3d50b976d968"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.9.0/stratactl-1.9.0-linux-amd64.tar.gz"
      sha256 "311d60e72b1e54c4fc389737143d11d37ebcdbb10075f7ef0a10306c8f405c88"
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
