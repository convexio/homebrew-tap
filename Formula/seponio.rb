class Seponio < Formula
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"
  version "0.4.2"

  on_macos do
    on_arm do
      url "https://dl.seponio.com/seponio/0.4.2/seponio-0.4.2-darwin-arm64.tar.gz"
      sha256 "69501b4054cc6274213029d16e01f20b111632343d43b044fd2b0347473a80f5"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.4.2/seponio-0.4.2-darwin-amd64.tar.gz"
      sha256 "41d6798280d54e1280058f40e044d7288b9d344e0608a99fd63839d8838abc40"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.seponio.com/seponio/0.4.2/seponio-0.4.2-linux-arm64.tar.gz"
      sha256 "5fa29db00393906fce0363e0ad87db822620e14cf71d1776d6a9d93e01dbc4e0"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.4.2/seponio-0.4.2-linux-amd64.tar.gz"
      sha256 "54a5919422cde809b5862ce7802a3ce402564ad79e04fd806e7f12d4cd65d961"
    end
  end

  def install
    bin.install "seponio"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/seponio --version")
  end
end
