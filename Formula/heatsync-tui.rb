# written by packaging/taps.sh in heatsync-tui: change it there, not here
class HeatsyncTui < Formula
  desc "Live multichat in the terminal: twitch, kick and youtube, real emotes, vim keys"
  homepage "https://heatsync.org"
  version "0.20.4"
  license "MIT"
  head "https://github.com/mellen9999/heatsync-tui.git", branch: "main"

  # apple silicon: the release's own binary, no rust and no compile. everywhere else: the tagged source
  on_macos do
    on_arm do
      url "https://github.com/mellen9999/heatsync-tui/releases/download/v0.20.4/heatsync-tui-aarch64-macos"
      sha256 "7e51d58184ed2a34bd7d241734f414e0882c9bebc8f193b6cd4d6749f94029c7"
    end
    on_intel do
      url "https://github.com/mellen9999/heatsync-tui/archive/refs/tags/v0.20.4.tar.gz"
      sha256 "517d7f4c3a7f4af3a2cd902a85dd9db99b1266c4a2e786fa1dc6a40bdb936c6c"
      depends_on "rust" => :build
    end
  end
  on_linux do
    url "https://github.com/mellen9999/heatsync-tui/archive/refs/tags/v0.20.4.tar.gz"
    sha256 "517d7f4c3a7f4af3a2cd902a85dd9db99b1266c4a2e786fa1dc6a40bdb936c6c"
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
