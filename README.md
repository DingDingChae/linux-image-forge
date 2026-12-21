# Linux Image Forge

Linux Image Forge turns declarative recipes into repeatable Linux image artifacts.

## Documentation Site

The Material Design 3 landing page and documentation site is published from [`site/`](site/) and deployed by [`.github/workflows/pages.yml`](.github/workflows/pages.yml). Open the local preview at `site/index.html`, browse bundled articles at `site/docs.html`, and customize the shell at `site/settings.html`.

The static surface is honest about placeholders: download links and real built-artifact captures remain placeholders until a verified release and capture set exist.

## Image pipeline usage

Validate a configuration, then build a cloud-init seed image:

```powershell
pwsh -File scripts/validate-config.ps1 -Config configs/examples/minimal-server.json
pwsh -File scripts/build-image.ps1 -Config configs/examples/minimal-server.json
```

On Linux use `scripts/validate-config.sh` and `scripts/build-image.sh`. Add `--dry-run` to inspect naming and generated inputs without invoking `xorriso`. A real build requires `xorriso` (or `genisoimage`) on `PATH`; the ISO contains `user-data` and `meta-data`, while the installer/VM supplies the bootable disk. Output names follow `<distro>-<version>-<arch>-<bootmode>-<timestamp>.iso`; `both` emits BIOS and UEFI variants. The complete JSON contract is in `configs/schema.json`, with examples for a minimal server, developer workstation, and kiosk.

Run `python -m pytest tests` for config parsing and schema rejection tests.

## Dim Sum condition

The dim sum code (the dim sum surprise, its switch and the dim sum release code
names) can never be turned off and may not be modified, removed or bypassed
without written permission. See `LICENSE`.

## Feature conditions

Each feature the software ships is protected by its own condition in `LICENSE`. No one may modify,
remove, disable or bypass a protected feature without written permission.
