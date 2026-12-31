# Homebrew tap for bruj0 projects

## Keyspout 2.0.0

Both Homebrew options install [stable v2.0.0](https://github.com/bruj0/keyspout/releases/tag/v2.0.0).
Choose one method. Keep your v1 vault separate.

### Operator, Vault and the CLI

On macOS 14 or later, sign in as the intended Operator. Apple has not
notarized this build. [Verify the release](https://github.com/bruj0/keyspout/blob/main/SECURITY.md)
and follow the [Mac setup guide](https://bruj0.net/keyspout/docs/#desktop-setup).

```sh
brew install --cask bruj0/tap/keyspout
```

Finish setup in Terminal. If prompted, approve creation of the standard
`keyspout` account. Enter the new vault password twice at the hidden prompts.
Run `/usr/local/bin/ksp --version` and check for `ksp 2.0.0`.

### CLI only

```sh
brew install bruj0/tap/ksp
command -v ksp
ksp --version
```

Homebrew selects the archive for your CPU and verifies its SHA-256.
Expect `ksp 2.0.0`. If you see v1, stop and check your PATH before setup.

[Website](https://bruj0.net/keyspout/) · [Homebrew guide](https://bruj0.net/keyspout/docs/#binary) · [Verify the build](https://github.com/bruj0/keyspout/blob/main/SECURITY.md)
