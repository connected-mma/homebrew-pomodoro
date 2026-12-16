# Homebrew tap for Pomodoro

A Homebrew tap for [Pomodoro](https://github.com/connected-mma/pomodoro-tracker), a Pomodoro timer and tracker for macOS with a menu bar countdown, daily goals, stats and more.

## Install

```
brew install --cask connected-mma/pomodoro/pomodoro
```

Update with `brew update && brew upgrade --cask pomodoro`, and remove with `brew uninstall --cask --zap pomodoro`.

Requires macOS 14 (Sonoma) or later, on Apple Silicon or Intel.

The cask in `Casks/pomodoro.rb` is generated and updated by `./release.sh` in the main repository; don't edit it by hand.
