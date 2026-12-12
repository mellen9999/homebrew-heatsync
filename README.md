# homebrew-heatsync

homebrew tap for [heatsync-tui](https://github.com/mellen9999/heatsync-tui): live multichat in the terminal — twitch, kick and youtube, real emotes, vim keys. macos and linux.

## install

```sh
brew install mellen9999/heatsync/heatsync-tui
heatsync-tui --version
```

use the full name: it taps and installs in one step. (a bare `brew install heatsync-tui` after `brew tap` is refused by current homebrew until you run `brew trust mellen9999/heatsync`.)

builds from source with rust, so the first install takes a few minutes. update: `brew update && brew upgrade heatsync-tui`

## maintainers

after a new heatsync-tui release:

```sh
scripts/bump.sh 0.15.2
git commit -am "heatsync-tui 0.15.2" && git push
```
