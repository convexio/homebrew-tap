class Passage < Formula
  desc "Native age-backed password manager with post-quantum remote transfer and QR device pairing"
  homepage "https://github.com/convexio/passage"
  version "0.4.0"
  license "MIT"

  conflicts_with "passage", because: "both install a `passage` binary"

  on_macos do
    on_arm do
      url "https://github.com/convexio/passage/releases/download/cli-v0.4.0/passage-0.4.0-aarch64-apple-darwin.tar.xz"
      sha256 "0af369a51fe18ee13f81dad28b8e30095853fdb335aff0f967fe3ad445875834"
    end
    on_intel do
      url "https://github.com/convexio/passage/releases/download/cli-v0.4.0/passage-0.4.0-x86_64-apple-darwin.tar.xz"
      sha256 "513f2f40b43489076fde54bd209d2d17cc010a4911ec02f98ac0831f6dcabefd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convexio/passage/releases/download/cli-v0.4.0/passage-0.4.0-aarch64-unknown-linux-musl.tar.xz"
      sha256 "0cd9d9b156d39beb2b200fdd922c0eb4e413bbcc181282d95881dcc460327772"
    end
    on_intel do
      url "https://github.com/convexio/passage/releases/download/cli-v0.4.0/passage-0.4.0-x86_64-unknown-linux-musl.tar.xz"
      sha256 "91006d3bf223f29bbdfdfcc8d857e28834b4107aa58d0515af401b9754968013"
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
