# guitaripod Homebrew Tap

This is a Homebrew tap for installing tools created by @guitaripod.

## How to use

```bash
brew tap guitaripod/tap
brew trust guitaripod/tap   # Homebrew 7 and later ask for this once
brew install speedrun-cli
# or
brew install pomme
# or
brew install starcraft-cli
```

## Available Formulae

- **speedrun-cli** - Browse speedrun.com leaderboards from your terminal
- **pomme** - A powerful CLI tool for App Store Connect analytics, sales reports, and app management. [GitHub](https://github.com/guitaripod/pomme)
- **starcraft-cli** - Command-line tool for tracking StarCraft 2 esports. [GitHub](https://github.com/guitaripod/StarCraftKit)

## Services

`tailscode-server` (prebuilt, Apple silicon; called `claude-bridge` before 1.52.0) and `delegate` are signed under a fixed identity, so macOS keeps a firewall or privacy permission across `brew upgrade`.

```bash
brew install tailscode-server delegate
brew services start tailscode-server
tailscode-server pair
```
