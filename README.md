# Linux Image Forge

Fully automatic Debian and Ubuntu image setup with a desktop app for guided, reproducible provisioning.

## What it does

Linux Image Forge generates unattended-install images for Debian 12/13 and Ubuntu 24.04. You pick a distribution, version, architecture, boot mode, partition layout, user account, SSH access, package list, hostname, timezone, and locale — then generate a ready-to-boot image. No manual steps during installation.

## Quick start

```bash
git clone https://github.com/DingDingChae/linux-image-forge.git
cd linux-image-forge
./build.sh
```

On Windows, double-click `build.bat`.

## Features

- **Automatic image generation** for Debian 12/13 and Ubuntu 24.04
- **BIOS and UEFI boot mode** support
- **Guided desktop app** with Material Design 3 interface
- **Configuration schema** with validation
- **Example configs** for minimal server, developer workstation, and kiosk
- **Export** configurations to JSON, YAML, or TOML
- **Local version history** for configuration snapshots
- **Offline documentation** bundled into the desktop app
- **Landing page and docs site** with full feature articles

## Repository structure

```
app/           Electron desktop application
configs/       JSON schema and example configurations
docs/          Feature documentation and user guides
scripts/       Image generation and validation scripts
site/          Material Design 3 landing page and documentation site
```

## Build scripts

| Script | Purpose |
|--------|---------|
| `build.bat` | Install dependencies and build the desktop app on Windows |
| `build.sh` | Install dependencies and build on Linux/macOS |
| `build-installer.bat` | Produce a Squirrel.Windows installer on Windows |
| `download-dependencies.bat` | Fetch all build dependencies |
| `download-dependencies.sh` | Fetch all build dependencies on Linux/macOS |

## Documentation

Every feature is documented in its own article under `docs/features/`. The landing page at `site/index.html` links to the documentation browser at `site/docs.html`.

## License

MIT
