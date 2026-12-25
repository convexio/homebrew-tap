class Stratactl < Formula
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"
  version "1.10.0"

  on_macos do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.10.0/stratactl-1.10.0-darwin-arm64.tar.gz"
      sha256 "07cb06d23f8f8bdec4aa4771aa92a3e947113d6cb95797f90fec5c874f8c012f"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.10.0/stratactl-1.10.0-darwin-amd64.tar.gz"
      sha256 "390ddebf3b563787e5521372b3b790995c085aecad1e200a86af009f3be965b0"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.10.0/stratactl-1.10.0-linux-arm64.tar.gz"
      sha256 "828cca674530e83c3e8043db55d62e10228ec86e121bb6355cc7ca4fa3960363"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.10.0/stratactl-1.10.0-linux-amd64.tar.gz"
      sha256 "e1f61f6c49e279ec718a65dbcc3ddef27b9550b9e57cade3bd939bba0aff699e"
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
