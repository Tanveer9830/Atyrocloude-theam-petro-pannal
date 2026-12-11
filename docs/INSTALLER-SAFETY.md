# Installer safety — ATYRO CLOUD

**Made by Tanveer**

Start the unified menu with:

```bash
bash install.sh
```

Or run the latest bootstrap from the repository:

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/Tanveer9830/Atyrocloude-theam-petro-pannal/main/install.sh)
```

## Menu options

1. **Install Pterodactyl Panel** — provides the official installation guide and explains required services. It deliberately does not execute an unverified remote root script or guess OS, domain, database, or TLS settings.
2. **Install ATYRO Theme** — detects a Panel directory and prints its version. It does not patch the Panel because this repository does not yet contain a tested production integration patch.
3. **Check prerequisites** — checks for Bash, curl, PHP, Composer, Git, OS and architecture.

## Before enabling automatic installation

- Test on a disposable Pterodactyl v1.11.x staging server.
- Build and verify a version-specific Laravel/React integration patch.
- Back up the database and complete Panel directory.
- Detect local modifications and refuse unsafe overwrites.
- Make install/update/uninstall idempotent.
- Verify file ownership and permissions.
- Test rollback and preserve user configuration.
- Require explicit confirmation before system-level changes.

Never run an unverified installer on a production server.
