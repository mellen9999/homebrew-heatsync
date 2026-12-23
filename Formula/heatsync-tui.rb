# written by packaging/taps.sh in heatsync-tui: change it there, not here
class HeatsyncTui < Formula
  desc "Live multichat in the terminal: twitch, kick and youtube, real emotes, vim keys"
  homepage "https://heatsync.org"
  version "0.20.18"
  license "MIT"
  head "https://github.com/mellen9999/heatsync-tui.git", branch: "main"

  # apple silicon: the release's own binary, no rust and no compile. everywhere else: the tagged source
  on_macos do
    on_arm do
      url "https://github.com/mellen9999/heatsync-tui/releases/download/v0.20.18/heatsync-tui-aarch64-macos"
      sha256 "9a91853057a2b5f9b7ba0dc23798a5b6253867fcaa2305b61fd413d8ea272f3c"
    end
    on_intel do
      url "https://github.com/mellen9999/heatsync-tui/archive/refs/tags/v0.20.18.tar.gz"
      sha256 "b2b2a68baa6e04fbc8efeee2f11bb2df5c4983d19ac38168e4fa8619ba22b19d"
      depends_on "rust" => :build
    end
  end
  on_linux do
    url "https://github.com/mellen9999/heatsync-tui/archive/refs/tags/v0.20.18.tar.gz"
    sha256 "b2b2a68baa6e04fbc8efeee2f11bb2df5c4983d19ac38168e4fa8619ba22b19d"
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
