# Loquat for Homebrew

[Loquat](https://github.com/FrancisZamora/loquat) backs up AI chats and memories to an encrypted local vault. This tap supports Intel and Apple silicon Macs.

Review the [formula](https://github.com/FrancisZamora/homebrew-loquat/blob/main/Formula/loquat.rb) before trusting it. Skip the first line if your Homebrew version has no `trust` command.

```sh
brew trust --formula franciszamora/loquat/loquat
brew install franciszamora/loquat/loquat
loquat
```

Alternatively, run `brew tap franciszamora/loquat` once and then `brew install loquat`. The formula verifies the release archive with SHA-256 and installs its bundled dependency wheels in a private Python environment.

For upgrades, run `brew update` and `brew upgrade franciszamora/loquat/loquat`. From 0.8.2, Chrome capture and hourly backups follow upgrades. When upgrading from an older version, run `loquat browser install` and `loquat schedule install` once if you use them, and load the extension from `~/.loquat/extension`.

See the [setup and recovery guide](https://github.com/FrancisZamora/loquat#make-your-first-backup).
