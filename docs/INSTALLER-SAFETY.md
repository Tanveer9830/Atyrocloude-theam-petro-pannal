# Installer safety — ATYRO CLOUD

**Made by Tanveer**

Run the current menu with `bash installer/atyro-installer.sh`.

It presents:
1. Install ATYRO CLOUD Theme
2. Install Pterodactyl Panel

At this development stage both choices are intentionally non-destructive. The theme choice detects common Panel directories but refuses to patch the Panel because the repository does not yet contain a verified integration patch. The Panel choice links to the official installation guide and does not execute a remote script.

## Requirements before production installation

- A disposable Pterodactyl v1.11.x staging server.
- Exact version detection and a tested compatibility allow-list.
- Verified database and Panel-directory backups.
- File ownership manifest and idempotent install/update/uninstall.
- Detection of unexpected local modifications.
- Tested rollback from backup.
- Explicit confirmation before any system-level changes.

Never run an unverified installer on a production server.
