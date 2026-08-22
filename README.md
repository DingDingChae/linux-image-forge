# Linux Image Forge

Build reproducible unattended Debian 12/13 and Ubuntu 24.04 cloud-init seed images for `amd64` or `arm64`, in BIOS, UEFI, or both modes. The builder emits a CIDATA ISO named `<distro>-<version>-<arch>-<bootmode>-<timestamp>.iso`; attach it to the matching installer or VM. No app, site, docs, or workflow files are part of this tool.

## Usage

Validate a configuration, then build a seed image:

```powershell
pwsh -File scripts/validate-config.ps1 -Config configs/examples/minimal-server.json
pwsh -File scripts/build-image.ps1 -Config configs/examples/minimal-server.json
```

On Linux use `scripts/validate-config.sh` and `scripts/build-image.sh`. Add `--dry-run` to inspect naming and generated inputs without invoking `xorriso`. A real build requires `xorriso` (or `genisoimage`) on `PATH`; the ISO contains `user-data` and `meta-data`, while the installer/VM supplies the bootable disk. Configures partitioning through the selected installer, creates the requested user, enables SSH, installs packages, and applies hostname, timezone, and locale.

The complete JSON contract is in `configs/schema.json`; examples cover a minimal server, developer workstation, and kiosk. Tests run with `python -m pytest tests` and exercise JSON/schema parsing and rejection paths.
