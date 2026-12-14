# smartcard-go Homebrew Tap

Official Homebrew tap for the [smartcard-go](https://github.com/smartcard-go)
ecosystem of pure-Go smartcard CLIs, PKCS#11 v3.2 modules, OpenSSH Security Key
provider, and PAM authentication stack.

## Usage

```bash
brew tap smartcard-go/tap
```

### Pure-Go CLIs (with Bash, Zsh, and Fish completions)

```bash
brew install --HEAD smartcard-go/tap/piv
brew install --HEAD smartcard-go/tap/yubikey
brew install --HEAD smartcard-go/tap/fido2
brew install --HEAD smartcard-go/tap/openpgp
brew install --HEAD smartcard-go/tap/piv-pki
brew install --HEAD smartcard-go/tap/piv-ssh-agent
brew install --HEAD smartcard-go/tap/piv-gitsign
brew install --HEAD smartcard-go/tap/age-plugin-piv
brew install --HEAD smartcard-go/tap/age-plugin-fido2
brew install --HEAD smartcard-go/tap/epost
brew install --HEAD smartcard-go/tap/vpcd
brew install --HEAD smartcard-go/tap/pcsc
```

### Native System Modules

```bash
brew install --HEAD smartcard-go/tap/piv-pkcs11
brew install --HEAD smartcard-go/tap/yubikey-pkcs11
brew install --HEAD smartcard-go/tap/ssh-sk-provider
brew install --HEAD smartcard-go/tap/pam-smartcard
```
