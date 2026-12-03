# CMNLabs Homebrew tap

Homebrew casks for apps by CMNLabs.

## Install

Install an app by its full name, which adds this tap and trusts that app's cask for you:

| App | Install |
| --- | --- |
| [Typer Util](https://www.typerutil.app/) | `brew install --cask cmnlabs/tap/typer-util` |

Already installed it from the website? Add `--adopt` so Homebrew takes over that copy instead of
stopping at "there is already an App":

```sh
brew install --cask --adopt cmnlabs/tap/typer-util
```

Typer Util also updates itself from within the app.

## How the casks are kept current

Each app's release workflow updates its cask here when a release is published. The Check workflow lints
and audits every cask on each push.
