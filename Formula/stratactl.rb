class Stratactl < Formula
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"
  version "1.12.0"

  on_macos do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.12.0/stratactl-1.12.0-darwin-arm64.tar.gz"
      sha256 "efda182172aa538166719b2bd087f6388e572e922a15c124cb45f9c46faff410"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.12.0/stratactl-1.12.0-darwin-amd64.tar.gz"
      sha256 "5855a5a862e36efb95a13ae4bee3cf239b508dc1a6181aeee736628b24b8e070"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.strataplane.com/strataplane/1.12.0/stratactl-1.12.0-linux-arm64.tar.gz"
      sha256 "888522bb68aaac3073092b4654c28072056f0185ba6775f2787719f4dc4e762d"
    end
    on_intel do
      url "https://dl.strataplane.com/strataplane/1.12.0/stratactl-1.12.0-linux-amd64.tar.gz"
      sha256 "4f067ba495a1414cb6a0682bb99d1b94039d02b811bcd5eb661f9ea292eaf155"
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
