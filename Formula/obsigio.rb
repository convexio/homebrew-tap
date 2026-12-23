class Obsigio < Formula
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.6.0/obsigio-0.6.0-darwin-arm64.tar.gz"
      sha256 "bd30d6bee43612f917848450334d1c25c1a6cf3266839b56e5eb556cd505c26e"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.6.0/obsigio-0.6.0-darwin-amd64.tar.gz"
      sha256 "a99d83097589c7a600f273b208713b7fcaf1ce7141febd31c0724bfa941f2e70"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.6.0/obsigio-0.6.0-linux-arm64.tar.gz"
      sha256 "10474d1e0c83609e21f54a9a68b9e41cf9f76a11c1ebfb034a4fc620773d78c9"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.6.0/obsigio-0.6.0-linux-amd64.tar.gz"
      sha256 "85261e0b6f67a93a6921a96bb03f8dfacf320c7486a82d481313d3d506c56c9e"
    end
  end

  def install
    bin.install "obsigio"
    generate_completions_from_executable(bin/"obsigio", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/obsigio --version")
  end
end
