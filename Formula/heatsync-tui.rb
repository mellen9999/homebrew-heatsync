# written by packaging/taps.sh in heatsync-tui: change it there, not here
class HeatsyncTui < Formula
  desc "Live multichat in the terminal: twitch, kick and youtube, real emotes, vim keys"
  homepage "https://heatsync.org"
  version "0.20.20"
  license "MIT"
  head "https://github.com/mellen9999/heatsync-tui.git", branch: "main"

  # apple silicon: the release's own binary, no rust and no compile. everywhere else: the tagged source
  on_macos do
    on_arm do
      url "https://github.com/mellen9999/heatsync-tui/releases/download/v0.20.20/heatsync-tui-aarch64-macos"
      sha256 "a450b82bb2b45c03886762608186de7e4cc611a584cfb46461dc1af19d0dae50"
    end
    on_intel do
      url "https://github.com/mellen9999/heatsync-tui/archive/refs/tags/v0.20.20.tar.gz"
      sha256 "623dea8ecaef5da517ee917b6b8e084f28d8d4bad6c5bd80d8802bfb502da3f4"
      depends_on "rust" => :build
    end
  end
  on_linux do
    url "https://github.com/mellen9999/heatsync-tui/archive/refs/tags/v0.20.20.tar.gz"
    sha256 "623dea8ecaef5da517ee917b6b8e084f28d8d4bad6c5bd80d8802bfb502da3f4"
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
