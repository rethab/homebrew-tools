# homebrew-tools

Casks for upstream release builds that are signed with the vendor's Developer ID.
Homebrew's formulae are built from source and only ad-hoc signed, so firewalls such
as LuLu treat every upgrade as a new binary and drop the existing rules.

```bash
brew tap rethab/tools
brew trust rethab/tools
brew uninstall gh   # a formula's binary would block linking the cask's
brew install --cask rethab/tools/gh-signed
```

| Cask             | Upstream | Replaces formula |
|------------------|----------|------------------|
| `gh-signed`      | [cli/cli](https://github.com/cli/cli) macOS arm64 zip | `gh` |
| `mongosh-signed` | [mongodb-js/mongosh](https://github.com/mongodb-js/mongosh) macOS arm64 zip | `mongosh` |

A scheduled workflow bumps each cask to the latest release. It refuses a release
unless the download matches GitHub's published digest and the binary is notarized
and signed by the expected team.

To add a cask, add one line per cask to `.github/workflows/bump-casks.yml`.
