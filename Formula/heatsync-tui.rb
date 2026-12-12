class HeatsyncTui < Formula
  desc "Live multichat in the terminal: twitch, kick and youtube, real emotes, vim keys"
  homepage "https://heatsync.org"
  url "https://github.com/mellen9999/heatsync-tui/archive/refs/tags/v0.16.0.tar.gz"
  sha256 "b08b6a6a7b5b8676fc179da72112d07070915357eb29856fda59fbadf07a0dc2"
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
