class Passage < Formula
  desc "Native age-backed password manager with post-quantum remote transfer and QR device pairing"
  homepage "https://github.com/convexio/passage"
  version "0.3.0"
  license "MIT"

  conflicts_with "passage", because: "both install a `passage` binary"

  on_macos do
    on_arm do
      url "https://github.com/convexio/passage/releases/download/cli-v0.3.0/passage-0.3.0-aarch64-apple-darwin.tar.xz"
      sha256 "a79ad789cd989adc398af8325fc9d41b3215626f67d3adf2cbd59a8beb4b6911"
    end
    on_intel do
      url "https://github.com/convexio/passage/releases/download/cli-v0.3.0/passage-0.3.0-x86_64-apple-darwin.tar.xz"
      sha256 "321e208ec6e6d48ebb9d5389099078083b9ae0f88fe4034b487cd997a9c79f37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convexio/passage/releases/download/cli-v0.3.0/passage-0.3.0-aarch64-unknown-linux-musl.tar.xz"
      sha256 "31dc488a41037bb9a1584e873f967510b07ab3780eb800946d0048c2411c6ae4"
    end
    on_intel do
      url "https://github.com/convexio/passage/releases/download/cli-v0.3.0/passage-0.3.0-x86_64-unknown-linux-musl.tar.xz"
      sha256 "7dcd9dbc0f67cac4f9239c7b2841c3b70959f0c58a2b8be355bb6b6a8854b431"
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
