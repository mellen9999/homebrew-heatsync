# written by packaging/taps.sh in heatsync-tui: change it there, not here
class HeatsyncTui < Formula
  desc "Live multichat in the terminal: twitch, kick and youtube, real emotes, vim keys"
  homepage "https://heatsync.org"
  version "0.20.11"
  license "MIT"
  head "https://github.com/mellen9999/heatsync-tui.git", branch: "main"

  # apple silicon: the release's own binary, no rust and no compile. everywhere else: the tagged source
  on_macos do
    on_arm do
      url "https://github.com/mellen9999/heatsync-tui/releases/download/v0.20.11/heatsync-tui-aarch64-macos"
      sha256 "f7979c070dd25506998c149f14c6c6f8e0999451f3f3f68c51d26d9b19c7c24c"
    end
    on_intel do
      url "https://github.com/mellen9999/heatsync-tui/archive/refs/tags/v0.20.11.tar.gz"
      sha256 "2bbea75f9e3299cbbff055abc175d9408de17deab3c004601efd621672a4cb0b"
      depends_on "rust" => :build
    end
  end
  on_linux do
    url "https://github.com/mellen9999/heatsync-tui/archive/refs/tags/v0.20.11.tar.gz"
    sha256 "2bbea75f9e3299cbbff055abc175d9408de17deab3c004601efd621672a4cb0b"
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
