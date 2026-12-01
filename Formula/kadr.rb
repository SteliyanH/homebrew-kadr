class Kadr < Formula
  desc "Inspect video files and save exact frames from them"
  homepage "https://github.com/SteliyanH/kadr-cli"
  url "https://github.com/SteliyanH/kadr-cli/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f2954e03dbc50518c5ea9ddc7dae2eee76e4af7d7e070ff78dadd3bb8dc68bc2"
  license "Apache-2.0"
  head "https://github.com/SteliyanH/kadr-cli.git", branch: "main"

  depends_on xcode: ["26.0", :build]
  depends_on macos: :sonoma

  def install
    system "swift", "build", "--disable-sandbox", "--configuration", "release", "--product", "kadr"
    bin.install ".build/release/kadr"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/kadr --version").strip

    (testpath/"notes.txt").write "not a video"
    assert_match "notes.txt", shell_output("#{bin}/kadr inspect notes.txt 2>&1", 1)
  end
end
