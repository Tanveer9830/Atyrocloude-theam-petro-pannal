# ATYRO CLOUD HOSTING

**Premium black-and-crimson Pterodactyl Panel theme concept**  
**Made by Tanveer**

Target platform: Pterodactyl Panel v1.11.x.

## Current contents

- Stage 0 architecture notes.
- Stage 1 design tokens and design-system specification.
- Responsive static dashboard preview in `preview/`.
- Non-destructive two-option installer menu in `installer/`.

## Preview

Open `preview/index.html` in a browser. It is a static design preview and is not connected to a Panel API. Resource values are intentionally not fabricated.

## Installer menu

```bash
bash installer/atyro-installer.sh
```

The menu offers:
1. Install ATYRO CLOUD Theme
2. Install Pterodactyl Panel

Both options are currently non-destructive scaffolds. The theme option refuses to patch a Panel until a tested version-specific integration exists. The Panel option links to the official installation guide instead of running an unverified remote script.

## Development status

See [DEVELOPMENT_PROGRESS.md](DEVELOPMENT_PROGRESS.md), [design system](docs/DESIGN-SYSTEM.md) and [installer safety](docs/INSTALLER-SAFETY.md).

Pterodactyl remains the property of its respective authors and retains its own license. ATYRO CLOUD is an independent theme project.
