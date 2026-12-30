# homebrew-tap

Homebrew tap for [Agent Deck](https://github.com/ryanjayleyva/agent-deck), a terminal picker that starts a coding agent and hands work to another agent or session.

## Requirements

- macOS on Apple silicon (arm64). The formula declares `depends_on :macos` and `depends_on arch: :arm64`, so it will not install on Intel Macs or Linux.
- [Homebrew](https://brew.sh)

## Install

```sh
brew install ryanjayleyva/tap/agent-deck
```

Use the full name. Homebrew only runs code from a third-party tap that you trust, and installing by the full name trusts just this formula.

## What gets installed

The `agent-deck` formula (v1.0.0, Apache-2.0) installs:

- the `agent-deck` binary, into Homebrew's `bin`
- the Rex and WezTerm Lua modules (`rex.lua`, `wezterm.lua`, `launcher.lua`, in an `integrations` folder), into the formula's `pkgshare`
- `agents.conf`, into the same `pkgshare`

## Rex and WezTerm key bindings

To use the Rex or WezTerm key bindings, link the shared folder once:

```sh
ln -s "$(brew --prefix)/opt/agent-deck/share/agent-deck" ~/.config/rex/agent-deck
```

WezTerm users link the same folder to wherever WezTerm's `require` looks. `brew info ryanjayleyva/tap/agent-deck` shows this note again. Setup and usage are covered in the [Agent Deck README](https://github.com/ryanjayleyva/agent-deck#readme).

## Verify

- The formula downloads the prebuilt release archive `agent-deck-v1.0.0-aarch64-apple-darwin.tar.gz` from the upstream GitHub releases. It is pinned by SHA-256 in [`Formula/agent-deck.rb`](Formula/agent-deck.rb).
- `brew cat ryanjayleyva/tap/agent-deck` prints the formula so you can read it before installing.
- `brew test ryanjayleyva/tap/agent-deck` checks that the binary responds to `--version` and `--help`, and that `agents.conf` and the three Lua modules are in place.

## Upgrade and uninstall

```sh
brew update
brew upgrade ryanjayleyva/tap/agent-deck
brew uninstall agent-deck
```

If you created the `~/.config/rex/agent-deck` link, remove it yourself after uninstalling.

## Issues

- Problems with the formula or the install: open an issue in this repository.
- Problems with Agent Deck itself: open an issue in the [upstream repository](https://github.com/ryanjayleyva/agent-deck/issues).
