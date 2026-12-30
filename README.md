# Homebrew tap for bruj0 projects

## Keyspout for Mac

On macOS 14 or later, install Operator, Vault and the CLI together.

```sh
brew install --cask bruj0/tap/keyspout
```

The installer asks before creating the standard keyspout account. Enter the
vault password in Terminal. Apple has not notarized this beta.

[Mac setup guide](https://bruj0.net/keyspout/docs/#desktop-setup)

## CLI only

Use a fresh Mac or test account. Keep your v1 vault separate.

```sh
brew install bruj0/tap/ksp
ksp --version
```

Check the version against the release. If you see v1, stop before setup and check
`command -v ksp`. Homebrew selects the archive for your CPU and verifies
its SHA-256 digest.

[Website](https://bruj0.net/keyspout/) · [Homebrew guide](https://bruj0.net/keyspout/docs/#binary) · [Verify the build](https://github.com/bruj0/keyspout/blob/main/SECURITY.md)
