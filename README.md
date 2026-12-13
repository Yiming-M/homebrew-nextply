# homebrew-nextply

This is the Homebrew tap for [Nextply](https://github.com/Yiming-M/nextply), a Mac app that watches the Duolingo Chess board in your browser and suggests your next move, using a chess engine that runs on your Mac.

```bash
brew install --cask yiming-m/nextply/nextply
```

Nextply needs a Mac with Apple silicon and macOS 27 or later. Update it with `brew upgrade --cask nextply`, and remove it with `brew uninstall --cask nextply` (add `--zap` to delete its settings as well).

Nextply is unofficial and not affiliated with Duolingo.

## For the maintainer

To release a new version, attach `Nextply-<version>.dmg` to the GitHub release `v<version>` of `Yiming-M/nextply`, then set `version` and `sha256` in `Casks/nextply.rb`:

```bash
shasum -a 256 Nextply-<version>.dmg
brew style Casks/nextply.rb
brew audit --cask --online yiming-m/nextply/nextply
brew install --cask yiming-m/nextply/nextply && brew uninstall --cask yiming-m/nextply/nextply
```

`.github/workflows/tests.yml` runs `brew test-bot --only-tap-syntax` on every push to `main` and on every pull request.
