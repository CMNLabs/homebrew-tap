# CMNLabs Homebrew tap

Homebrew casks for apps by CMNLabs.

## Install

Install an app by its full name, which adds this tap and trusts that app's cask for you:

| App | Install |
| --- | --- |
| [Typer Util](https://www.typerutil.app/) | `brew install --cask cmnlabs/tap/typer-util` |

Typer Util also updates itself from within the app.

## How the casks are kept current

Each app's release workflow updates its cask here when a release is published. The Check workflow lints
and audits every cask on each push.
