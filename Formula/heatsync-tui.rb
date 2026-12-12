class HeatsyncTui < Formula
  desc "Heat-sorted live multichat in the terminal: twitch, kick and youtube (read-only)"
  homepage "https://heatsync.org"
  url "https://github.com/mellen9999/heatsync-tui/archive/refs/tags/v0.15.1.tar.gz"
  sha256 "6b5b2185cb75d8a74046054a209ea635e95c967d8d32c7b5224fe4e9e597faa6"
  license "MIT"
  head "https://github.com/mellen9999/heatsync-tui.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "tui")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heatsync-tui --version")
  end
end
