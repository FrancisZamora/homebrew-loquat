# Loquat for Homebrew

[Loquat](https://github.com/FrancisZamora/loquat) backs up AI chats and memories to an encrypted local vault. This tap supports Intel and Apple silicon Macs.

Review the [formula](https://github.com/FrancisZamora/homebrew-loquat/blob/main/Formula/loquat.rb) before trusting it. Skip the first line if your Homebrew version has no `trust` command.

```sh
brew trust --formula franciszamora/loquat/loquat
brew install franciszamora/loquat/loquat
loquat
```

Alternatively, run `brew tap franciszamora/loquat` once and then `brew install loquat`. The formula verifies the release archive with SHA-256 and installs its bundled dependency wheels in a private Python environment.

For upgrades, run `brew update` and `brew upgrade franciszamora/loquat/loquat`. Re-register the browser bridge with `loquat browser install` and load the updated extension folder after upgrading. If you use scheduled backups, run `loquat schedule remove` and then `loquat schedule install`.

See the [setup and recovery guide](https://github.com/FrancisZamora/loquat#make-your-first-backup).
