# Loquat for Homebrew

[Loquat](https://github.com/FrancisZamora/loquat) backs up AI chats and memories to an encrypted local vault. This tap supports Apple silicon Macs.

```sh
brew install FrancisZamora/loquat/loquat
loquat
```

Alternatively, run `brew tap FrancisZamora/loquat` once and then `brew install loquat`. Review the [formula](Formula/loquat.rb) if Homebrew asks for trust. The formula verifies the release archive with SHA-256 and installs its bundled dependency wheels in a private Python environment.

For upgrades, run `brew update` and `brew upgrade FrancisZamora/loquat/loquat`. Re-register the browser bridge with `loquat browser install` and load the updated extension folder after upgrading. Re-run `loquat schedule install` if you use scheduled backups.

See the [setup and recovery guide](https://github.com/FrancisZamora/loquat#make-your-first-backup).
