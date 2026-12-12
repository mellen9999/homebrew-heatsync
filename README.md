# homebrew-heatsync

homebrew tap for [heatsync-tui](https://github.com/mellen9999/heatsync-tui): heat-sorted live multichat in the terminal — twitch, kick and youtube (read-only). macos and linux.

## install

```sh
brew tap mellen9999/heatsync
brew install heatsync-tui
heatsync-tui --version
```

builds from source with rust, so the first install takes a few minutes. update: `brew update && brew upgrade heatsync-tui`

## maintainers

after a new heatsync-tui release:

```sh
scripts/bump.sh 0.15.2
git commit -am "heatsync-tui 0.15.2" && git push
```
