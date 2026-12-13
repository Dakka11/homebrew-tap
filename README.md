# Dakka11 Homebrew tap

Install the latest stable [welcome](https://github.com/Dakka11/welcome) release on macOS or Linux (ARM64 or x86-64):

```sh
brew install dakka11/tap/welcome
WELCOME_OFFLINE=1 command welcome
```

To upgrade:

```sh
brew update
brew upgrade welcome
```

The formula installs a checksum-pinned release archive, not a source build. For an older standalone bottle, run `brew tap dakka11/tap`, then `brew trust --formula dakka11/tap/welcome` on Homebrew versions that require trust. Check `brew upgrade --dry-run welcome` before upgrading. If you installed a development build from another tap, uninstall that build first. Your `~/.config/welcome` files are separate from the installation.

[Update Homebrew tap](https://github.com/Dakka11/welcome/actions/workflows/homebrew.yml) generates `Formula/welcome.rb` from the latest stable release after packaging succeeds. Make formula changes in the [template](https://github.com/Dakka11/welcome/blob/main/packaging/tap.rb.in), not in the generated file.
