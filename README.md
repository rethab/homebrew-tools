# homebrew-tools

Casks for upstream release builds that are signed with the vendor's Developer ID.
Homebrew's formulae are built from source and only ad-hoc signed, so firewalls such
as LuLu treat every upgrade as a new binary and drop the existing rules.

```bash
brew uninstall gh   # the formula's binary would block linking
brew tap rethab/tools
brew trust rethab/tools
brew install --cask rethab/tools/gh-signed
```

| Cask        | Upstream | Replaces formula |
|-------------|----------|------------------|
| `gh-signed` | [cli/cli](https://github.com/cli/cli) macOS arm64 zip | `gh` |

A scheduled workflow bumps each cask to the latest release and refuses to bump if the
new binary isn't signed by the expected team.
