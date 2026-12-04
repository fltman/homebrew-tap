# Homebrew tap for the Brattoo apps

Four free, open-source Mac apps that an AI agent can drive: https://apps.brattoo.com

```sh
brew install --cask fltman/tap/glimmer   # photo editor
brew install --cask fltman/tap/jammer    # podcast and speech editor
brew install --cask fltman/tap/drommer   # talks
brew install --cask fltman/tap/flimmer   # film studio
```

The apps are signed and notarized, need macOS 27 on Apple silicon, and update themselves (Sparkle), so `brew upgrade` leaves them alone. `brew uninstall --zap --cask <app>` also removes the app's data.

The casks download from each app's own site (glimmer.brattoo.com, jammer.brattoo.com, drommer.brattoo.com, flimmer.brattoo.com).

Licence: MIT.
