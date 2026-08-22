# Desktop application

Linux Image Forge includes an offline Electron desktop shell for guided Debian and Ubuntu unattended-image configuration. The Builder tab collects target details, shows the exact JSON preview, stores a local Git-backed snapshot, and invokes the image pipeline when available. Export uses the native save dialog and keeps the JSON representation stable for downstream tooling.

The shell is frameless, uses Material-style color roles and shape, and keeps navigation in a left-docked tab strip. Settings include language, per-language funny levels, theme, density, and accent. `Ctrl+Shift+F` opens the command palette. Search fields expose a `/ regex builder` affordance in their placeholder and remain local/offline.
