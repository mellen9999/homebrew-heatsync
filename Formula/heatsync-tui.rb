# written by packaging/taps.sh in heatsync-tui: change it there, not here
class HeatsyncTui < Formula
  desc "Live multichat in the terminal: twitch, kick and youtube, real emotes, vim keys"
  homepage "https://heatsync.org"
  version "0.20.12"
  license "MIT"
  head "https://github.com/mellen9999/heatsync-tui.git", branch: "main"

  # apple silicon: the release's own binary, no rust and no compile. everywhere else: the tagged source
  on_macos do
    on_arm do
      url "https://github.com/mellen9999/heatsync-tui/releases/download/v0.20.12/heatsync-tui-aarch64-macos"
      sha256 "0644db17963d548317edaf7aed4f39c5e9c7d913ca9cd8919ca50f44abbe2fac"
    end
    on_intel do
      url "https://github.com/mellen9999/heatsync-tui/archive/refs/tags/v0.20.12.tar.gz"
      sha256 "9c7caa731d7adc9d69f64066e9c563864e1f07085d4a32c2604732a99e4a100d"
      depends_on "rust" => :build
    end
  end
  on_linux do
    url "https://github.com/mellen9999/heatsync-tui/archive/refs/tags/v0.20.12.tar.gz"
    sha256 "9c7caa731d7adc9d69f64066e9c563864e1f07085d4a32c2604732a99e4a100d"
    depends_on "rust" => :build
  end

  head do
    depends_on "rust" => :build
  end

  def install
    if build.stable? && OS.mac? && Hardware::CPU.arm?
      bin.install "heatsync-tui-aarch64-macos" => "heatsync-tui"
      chmod 0755, bin/"heatsync-tui"
    else
      system "cargo", "install", *std_cargo_args(path: "tui")
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heatsync-tui --version")
  end
end
