# OpenOrange Homebrew Tap

Official Homebrew tap for **[OpenOrange](https://openorange.ai)**.

## Install

```bash
brew trust --formula openorangeai/tap/openorange
brew install openorangeai/tap/openorange
```

Homebrew asks you to trust a formula from a tap outside Homebrew before it loads it; the first line trusts only this one.
Installs the `oo` command (and `openorange`). The old name `openorangeai/tap/oo` still works and upgrades to `openorange`.
An install from before the rename may ask for the trust line again when it upgrades, because trust doesn't follow a rename.
See [docs.openorange.ai](https://docs.openorange.ai) and [OpenOrangeAI/openorange](https://github.com/OpenOrangeAI/openorange).
