# ATYRO CLOUD HOSTING

**Premium black-and-crimson Pterodactyl Panel theme concept**  
**Made by Tanveer**

Target platform: Pterodactyl Panel v1.11.x.

## One installer, two choices

The unified installer displays two side-by-side options:

1. **Install Pterodactyl Panel** — opens the official setup guidance and explains the required server components.
2. **Install ATYRO Theme** — detects an existing Panel and checks its version before proceeding.

It also includes a server prerequisite check.

### Run from a fresh server

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/Tanveer9830/Atyrocloude-theam-petro-pannal/main/install.sh)
```

Or clone the repository and run:

```bash
git clone https://github.com/Tanveer9830/Atyrocloude-theam-petro-pannal.git
cd Atyrocloude-theam-petro-pannal
bash install.sh
```

## Important installation status

The menu and bootstrap are in place, but **the actual Panel installer and production theme integration are not yet implemented**. This repository currently contains design tokens and a static preview, not a tested Laravel/React patch. The Panel option therefore sends you to the official installation guide instead of running an unverified root script. The theme option performs a preflight and refuses to alter Panel files until a compatible patch and rollback have been tested.

Official Pterodactyl guide: https://pterodactyl.io/panel/1.0/getting_started.html

## Preview

Open `preview/index.html` in a browser. It is a static design preview and is not connected to a Panel API.

## Project documentation

- [Development progress](DEVELOPMENT_PROGRESS.md)
- [Design system](docs/DESIGN-SYSTEM.md)
- [Installer safety](docs/INSTALLER-SAFETY.md)

Pterodactyl remains the property of its respective authors and retains its own license. ATYRO CLOUD is an independent theme project.
