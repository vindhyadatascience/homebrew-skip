# homebrew-skip (Vindhya Data Science)

Homebrew tap for the Vindhya Data Science build of the [Skip](https://skip.dev) CLI.
The `skip` cask installs `skip-macos.zip` from a
[vindhyadatascience/skip](https://github.com/vindhyadatascience/skip/releases) release,
built from that repository's `skipstone/` folder (Apache-2.0 with the Runtime Library
Exception, as upstream; the matching tag is the corresponding source).
`skip version` reports the VDS version, for example `Skip version 1.9.24-vds.1`.

It replaces the stock `skiptools/skip` cask, so remove that first:

```shell
brew uninstall --cask skip
brew tap vindhyadatascience/skip
brew install --cask vindhyadatascience/skip/skip
skip version
```

macOS only. The cask follows the structure of
[skiptools/homebrew-skip](https://github.com/skiptools/homebrew-skip)'s `Casks/skip.rb`.
