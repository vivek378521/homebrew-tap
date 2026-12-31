# Agenting Homebrew tap

Install [Agenting Hub](https://agenting.tech/hub) directly into Applications on macOS with current Homebrew.

```sh
brew install --cask vivek378521/tap/agenting-hub
```

Open Agenting Hub in Finder or run `agenting-hub`. The cask installs the matching formula as a dependency. It builds the launcher locally using macOS tools and uses Homebrew Python and uv to install the [tagged source](https://github.com/vivek378521/agenting-hub) with its frozen lockfile. The initial build needs access to PyPI. No separate pipx installation is needed.

For the terminal command without a Finder launcher, use `brew install --formula vivek378521/tap/agenting-hub` instead.

## Maintenance

Update with `brew update` followed by `brew upgrade`. To remove the launcher run `brew uninstall --cask vivek378521/tap/agenting-hub`. If you installed the formula separately, remove it with `brew uninstall --formula vivek378521/tap/agenting-hub`. Your local harness configurations and backups stay in place.
