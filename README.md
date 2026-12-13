# homebrew-heatsync

homebrew tap for [heatsync-tui](https://github.com/mellen9999/heatsync-tui): live multichat in the terminal — twitch, kick and youtube, real emotes, vim keys. macos and linux.

## install

```sh
brew install mellen9999/heatsync/heatsync-tui
heatsync-tui --version
```

use the full name: it taps and installs in one step. (a bare `brew install heatsync-tui` after `brew tap` is refused by current homebrew until you run `brew trust mellen9999/heatsync`.)

apple silicon gets the release's own binary, so it installs in seconds. intel macs and linux build from source with rust, so the first install there takes a few minutes. update: `brew update && brew upgrade heatsync-tui`

## maintainers

the formula is written by heatsync-tui's `packaging/taps.sh` at each release (`sh packaging/taps.sh push`); change it there, not here. every push runs `.github/workflows/test.yml`, which installs it on macos and linux.
