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

## Updating & Maintenance

This tap hosts multiple Oppa Engineering apps. Automated release jobs for each application update only their own `Casks/<app>.rb` and `Formula/<app>.rb` files and leave all other entries untouched.
