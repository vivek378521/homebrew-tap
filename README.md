# Agenting Homebrew tap

Install [Agenting Hub](https://agenting.tech/hub) on macOS and open the desktop window.

```sh
brew install vivek378521/tap/agenting-hub
agenting-hub
```

The formula uses Homebrew Python and uv to build an isolated environment from the tagged [source](https://github.com/vivek378521/agenting-hub) and its frozen dependency lockfile. The initial build needs access to PyPI. No separate pipx install is required.

## Optional Finder launcher

```sh
mkdir -p ~/Applications
ln -s "$(brew --prefix agenting-hub)/Agenting Hub.app" ~/Applications/
```

The link points to the current Homebrew installation across upgrades. If a launcher already exists, check it before adding another one.

## Maintenance

```sh
brew update
brew upgrade agenting-hub
brew test agenting-hub
```

To uninstall, run `brew uninstall agenting-hub` and remove the optional Finder link if you created it. Your harness settings and local backups stay in place.
