# Oppa Engineering Homebrew Tap

Official shared Homebrew tap for Oppa Engineering applications.

## Setup

```bash
brew tap oppaengineering/tap
```

## Applications

| Application | Platform | Install | Homepage |
| --- | --- | --- | --- |
| **Beam** | macOS (Universal DMG) | `brew install --cask oppaengineering/tap/beam` | https://beam.oppa.sh |
| **Beam** | Linux (`x86_64`) | `brew install oppaengineering/tap/beam` | https://beam.oppa.sh |

## Install & Upgrade to Latest

Homebrew caches tap metadata locally, so run `brew update` before upgrading to pull the newest release.

### macOS

```bash
# Install
brew install --cask oppaengineering/tap/beam

# Upgrade to latest
brew update && brew upgrade --cask beam
```

### Linux

```bash
# Install
brew install oppaengineering/tap/beam

# Upgrade to latest
brew update && brew upgrade beam
```

### Troubleshooting a stale tap cache

If Homebrew still installs an older version, refresh the tap clone and reinstall:

```bash
brew untap oppaengineering/tap && brew tap oppaengineering/tap && brew reinstall --cask oppaengineering/tap/beam
```

## Updating & Maintenance

This tap hosts multiple Oppa Engineering apps. Automated release jobs for each application update only their own `Casks/<app>.rb` and `Formula/<app>.rb` files and leave all other entries untouched.
