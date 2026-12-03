# CMNLabs Homebrew tap

Homebrew casks for apps by CMNLabs.

## Install

Homebrew only loads casks from taps you've trusted, so add the tap and trust it once:

```sh
brew tap cmnlabs/tap
brew trust --tap cmnlabs/tap
```

Then install an app:

| App | Install |
| --- | --- |
| [Typer Util](https://www.typerutil.app/) | `brew install --cask cmnlabs/tap/typer-util` |

Typer Util also updates itself from within the app.

## How the casks are kept current

Each app's release workflow updates its cask here when a release is published. The Check workflow lints
and audits every cask on each push.
