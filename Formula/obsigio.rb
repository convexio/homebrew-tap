class Obsigio < Formula
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.3.0/obsigio-0.3.0-darwin-arm64.tar.gz"
      sha256 "7ec1fc0c6283899bf0d38ad8f8bfb56f5042131bc82d3d484d130d796bae196d"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.3.0/obsigio-0.3.0-darwin-amd64.tar.gz"
      sha256 "4e1e87fcc8199f2e23c6d045161479729960c38e5d31fe03447c7bb4ec51fcba"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.3.0/obsigio-0.3.0-linux-arm64.tar.gz"
      sha256 "197bee7a124082f5c12ab1c5bd7a9081f3e3eb8f932bd4a646de82cde2090e4e"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.3.0/obsigio-0.3.0-linux-amd64.tar.gz"
      sha256 "6a888abbccfaec2f1e50ab32cab20f8211c0d3ce2d6b9af54cfb26684bb95a1e"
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
