# Homebrew tap for Assieme

[Assieme](https://github.com/MoatCast/Assieme) runs a team of Claude Code and Codex agents on your Mac. Install it with
[Homebrew](https://brew.sh):

```sh
brew install --cask moatcast/assieme/assieme
```

You need a Mac with Apple silicon. Assieme updates itself after that.

To remove it, choose Quit Assieme… in the app first, so that its background service and agents stop. Then run:

```sh
brew uninstall --cask assieme
```

Add `--zap` to also move Assieme's settings and saved teams to the Trash. Your projects and the agents' branches stay.

Report a problem in the [main repository](https://github.com/MoatCast/Assieme/issues).
