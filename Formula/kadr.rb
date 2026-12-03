class Kadr < Formula
  desc "Inspect, render and take exact frames from video, also as an MCP server"
  homepage "https://github.com/SteliyanH/kadr-cli"
  url "https://github.com/SteliyanH/kadr-cli/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "e8ae56bdfdd7bd6adeb5294cef7141b3b3ffeb31f8ae3de91c846267eeb67da5"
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

    initialize = '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18"}}'
    assert_match '"protocolVersion":"2025-06-18"', pipe_output("#{bin}/kadr mcp", "#{initialize}\n")
  end
end
