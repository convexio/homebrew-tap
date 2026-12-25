class Passage < Formula
  desc "Native age-backed password manager with post-quantum remote transfer and QR device pairing"
  homepage "https://github.com/convexio/passage"
  version "0.3.1"
  license "MIT"

  conflicts_with "passage", because: "both install a `passage` binary"

  on_macos do
    on_arm do
      url "https://github.com/convexio/passage/releases/download/cli-v0.3.1/passage-0.3.1-aarch64-apple-darwin.tar.xz"
      sha256 "8d90005a6ea6ee45e93428dcd5f234566b2c4fd01ac8063b9678c5b6a900e188"
    end
    on_intel do
      url "https://github.com/convexio/passage/releases/download/cli-v0.3.1/passage-0.3.1-x86_64-apple-darwin.tar.xz"
      sha256 "c15ef8a23c75fbc4ca0b9942909f7fc0137abf93310ee5e15b622506a405e42b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convexio/passage/releases/download/cli-v0.3.1/passage-0.3.1-aarch64-unknown-linux-musl.tar.xz"
      sha256 "7dad40ef834ec20fc15a49a8d11e332306aa37e6489f7cb0ebe8c8e4143c30d8"
    end
    on_intel do
      url "https://github.com/convexio/passage/releases/download/cli-v0.3.1/passage-0.3.1-x86_64-unknown-linux-musl.tar.xz"
      sha256 "ba618d7adee50a921b93c0a8d0fa3fac6aef50dc389b20293f4af4890b8b1d08"
    end
  end

  def install
    bin.install "passage"
    generate_completions_from_executable(bin/"passage", "completions")
    man_dir = buildpath/"man"
    system bin/"passage", "mangen", man_dir
    man1.install Dir[man_dir/"*.1"]
  end

  test do
    ENV["PASSAGE_DIR"] = testpath/"store"
    ENV["PASSAGE_IDENTITIES_FILE"] = testpath/"identities"
    system bin/"passage", "init", "--no-git"
    pipe_output("#{bin}/passage insert --multiline Email/test", "hunter2\n", 0)
    assert_path_exists testpath/"store/Email/test.age"
    assert_equal "hunter2", shell_output("#{bin}/passage show Email/test").chomp
  end
end
