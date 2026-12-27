# Krafter Labs Homebrew tap

```bash
brew tap krafterlabs/tap
brew trust krafterlabs/tap
```

Homebrew ignores packages from a third-party tap until you trust it.

## Packages

| Package | Install | Platforms |
|---|---|---|
| [ACP](https://github.com/krafterlabs/agent-control-plane) | `brew install krafterlabs/tap/acp` | macOS and Linux, Intel and ARM |
| 0x-excali | `brew install --cask krafterlabs/tap/0x-excali` | macOS |
| 0x-excali | `brew install krafterlabs/tap/ox-excali` | Linux, Intel |

The Linux formula is called `ox-excali` because `0x-excali` is not a valid Ruby class name.

This tap is public and needs no sign-in. The 0x-excali releases are private today, so only people with access can install 0x-excali.

## Upgrade and remove

```bash
brew update
brew upgrade
```

```bash
brew uninstall acp
brew untap krafterlabs/tap
```

## Publish a new release

The `sync-acp` workflow checks the latest [agent-control-plane release](https://github.com/krafterlabs/agent-control-plane/releases/latest) every six hours, verifies checksums and build provenance, installs and tests it on Linux, and commits `Formula/acp.rb` to `master` with a signed commit. CI then runs on macOS and Linux. Nothing to merge; run it from the Actions tab to publish at once. A failed run publishes nothing.

For anything else, each release needs a change here by hand.

```bash
scripts/bump.sh Formula/acp.rb 1.2.3
```

For 0x-excali run it for both `Casks/0x-excali.rb` and `Formula/ox-excali.rb`, then open a pull request. CI runs `brew style`, `readall` and `audit`, then installs and tests every formula the runner supports.

## Add a package

Add the file and a row to the Packages table. CI picks it up by itself.

- A command-line tool goes in `Formula/<name>.rb`, a macOS app in `Casks/<name>.rb`.
- Give it `desc`, `homepage`, `license` (formulae), `livecheck` and, for formulae, a `test` that runs the program.
- Follow the [Formula Cookbook](https://docs.brew.sh/Formula-Cookbook) and [Cask Cookbook](https://docs.brew.sh/Cask-Cookbook).

## What may go in this repository

This is the one repository meant to be public. Commit formulae, casks and their scripts only: no tokens, keys, private source or personal email addresses.
