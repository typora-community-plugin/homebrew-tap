# typora-community-plugin tap

Homebrew formulae for the [typora-community-plugin](https://github.com/typora-community-plugin/typora-community-plugin) ecosystem.

## typora-helper

A local filesystem helper that removes Typora's per-command approval dialogs on macOS.

```bash
brew install typora-community-plugin/tap/typora-helper
```

Optional zero-prompt mode (a launchd user agent that stays resident):

```bash
brew services start typora-helper
```

The binary is built and released by [typora-macos-helper](https://github.com/typora-community-plugin/typora-macos-helper). This tap only carries the formula; releases are pushed here automatically by that repository's release workflow.

## Formulae

| Formula | Description |
| --- | --- |
| `typora-helper` | Filesystem helper for typora-community-plugin (macOS 13+) |
