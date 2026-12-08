# ATYRO CLOUD HOSTING — Development Progress

**Project credit:** Made by Tanveer  
**Target:** Pterodactyl Panel v1.11.x  
**Inspected upstream baseline:** Pterodactyl Panel v1.11.10  
**Repository:** https://github.com/Tanveer9830/Atyrocloude-theam-petro-pannal

## Project status

- [x] Stage 0 — Source inspection and architecture planning
- [x] Stage 1 — Original ATYRO CLOUD design system (tokens and specification authored; integration/visual QA pending)
- [x] Stage 2 — Background, colors and global layout (static preview foundation; Panel integration pending)
- [x] Stage 3 — Sidebar and navigation (responsive preview only; Panel integration pending)
- [x] Stage 4 — Premium dashboard (static preview layout; live data integration pending)
- [ ] Stage 5 — Server cards and usage information (blocked on authenticated Panel API integration)
- [ ] Stage 6 — Login and authentication redesign
- [ ] Stage 7 — Branding and appearance settings
- [ ] Stage 8 — Admin theme customization
- [x] Stage 9 — Mobile responsiveness and animations (static preview responsive behavior; integration QA pending)
- [ ] Stage 10 — Testing, security and compatibility (not yet validated against a running Panel)
- [x] Stage 11 — Initial installer menu and safety documentation scaffold (production install not enabled)

**Stage gate:** Stop after every stage. Do not begin the next stage until Tanveer explicitly approves it. Development and testing must use a separate staging environment, never the live production panel.

## Stage 1 — Original design system

Created the initial framework-neutral design token stylesheet at `theme/tokens/atyro.css` and its specification at `docs/DESIGN-SYSTEM.md`. The stylesheet defines the requested black/crimson palette, semantic surfaces, typography scale, spacing, radii, restrained elevation, motion, focus states, and dark/light/AMOLED token modes. It is not yet imported into Pterodactyl; no Panel behavior or production files were changed. Validation is limited to source review because this repository does not contain a checked-out Panel build or a frontend test harness.

## Stage 0 — Source inspection

The upstream Pterodactyl Panel v1.11.10 source was inspected directly.

Findings from inspected files:

- `composer.json`: Laravel Framework `~10.48.23`; PHP constraints `^8.2 || ^8.3`.
- `package.json`: React `^16.14.0`, TypeScript toolchain `^4.7.3`, Tailwind CSS `^3.0.24`, styled-components and Webpack 4.
- `webpack.config.js`: React frontend entry is `resources/scripts/index.tsx`; compiled assets are emitted to `public/assets`.
- `resources/scripts/index.tsx`: mounts the React application from `resources/scripts/components/App`.
- `tailwind.config.js`: Tailwind scans `resources/scripts/**/*.{js,ts,tsx}`.
- `app/Providers/RouteServiceProvider.php`: separates authenticated web routes, admin routes, guest authentication routes, client API, application API and daemon API. Admin routes use `AdminAuthenticate`; authenticated web and API routes retain two-factor authentication middleware.

This is the v1.11-era Laravel/React/Webpack architecture, not a modern Vite/React 19 stack. Compatibility must be checked against the exact Panel tag being installed. The source inspection does not establish compatibility with every v1.11 patch release.

## Safest customization approach

1. Keep ATYRO CLOUD as a separately versioned theme package/repository layer rather than copying or replacing the entire upstream Panel.
2. Preserve Laravel authentication, 2FA, authorization, API controllers, server console, WebSocket flow, file manager, database features and Wings communication.
3. Build frontend additions using the existing React, TypeScript, Tailwind 3 and Webpack conventions.
4. Use a small, documented integration layer to load theme assets and settings. Do not assume newer Pterodactyl extension APIs exist in v1.11.x.
5. Store branding settings persistently in a dedicated settings table or equivalent supported storage. Validate values server-side and restrict writes to authorized administrators.
6. Store uploaded assets in a controlled non-executable location. Validate MIME type, extension, dimensions and file size; use generated safe filenames.
7. Read real server information through existing authenticated Panel data/API flows. Never invent CPU, RAM, disk or network statistics.

## ATYRO CLOUD design system

| Design token | Value |
|---|---|
| AMOLED Black | `#08090C` |
| Deep Black | `#0B0B0F` |
| Dark Charcoal | `#121218` |
| Card Background | `#16161D` |
| Primary Crimson | `#DC2626` |
| Deep Crimson | `#991B1B` |
| Primary Text | `#FFFFFF` |
| Secondary Text | `#92929E` |
| Border | `#26232A` |

### Background direction

Use a near-black foundation with restrained crimson radial illumination behind selected interface regions, subtle charcoal depth layers and optional low-contrast texture. Keep content readable and the red illumination controlled. Avoid a flat black page, full-screen red wash, excessive neon, random accent colors and distracting patterns. Respect reduced-motion preferences.

## Branding customization architecture

Proposed persistent settings include:

- Hosting name and panel title
- Company logo, favicon, login logo and login background
- Website URL, support URL, Discord invite and support email
- Footer and copyright text
- Primary, secondary and accent colors
- Dark, Light and AMOLED mode

Settings should be exposed through administrator-authorized backend routes/controllers. Public branding values may be read by the frontend, but secrets and administrative values must never be exposed. Add server-side validation, safe upload handling, preview, save, reset-to-default and audit-friendly change handling. Settings must survive refreshes, cache rebuilds and server restarts.

## Proposed repository structure

This is a proposed organization, not a claim that implementation files already exist. Exact integration paths will be adapted after a full checkout of the chosen v1.11.x source.

```text
atyro-cloud/
├── DEVELOPMENT_PROGRESS.md
├── README.md
├── LICENSE
├── branding/
│   ├── defaults/
│   ├── logos/
│   └── previews/
├── theme/
│   ├── assets/
│   ├── styles/
│   ├── tokens/
│   └── components/
├── integration/
│   ├── backend/
│   │   ├── config/
│   │   ├── database/
│   │   ├── routes/
│   │   └── validation/
│   └── frontend/
│       ├── dashboard/
│       ├── navigation/
│       ├── authentication/
│       └── admin-settings/
├── installer/
│   ├── atyro-installer.sh
│   ├── modules/
│   │   ├── install-theme.sh
│   │   └── install-panel.sh
│   ├── checks/
│   └── templates/
├── tests/
│   ├── compatibility/
│   ├── security/
│   └── installer/
└── docs/
    ├── INSTALL.md
    ├── BACKUP-AND-ROLLBACK.md
    ├── UPDATE.md
    ├── UNINSTALL.md
    └── SECURITY.md
```

## One-command installer plan

A single installer entry point will display two separate options:

1. **Install ATYRO CLOUD Theme** — detect the existing Panel path and exact version, check compatibility and dependencies, create and verify backups, show planned changes, then require confirmation before applying the theme.
2. **Install Pterodactyl Panel** — a separate guided installation flow. It must not overwrite an existing installation. It will check OS and required services, explain consequential changes and require confirmation before modifying the system.

The installer must verify release artifacts, avoid piping unverified remote scripts directly to a shell, log actions, support safe reruns and provide rollback guidance. Unsupported Panel versions must be rejected rather than force-installed.

## Backup, update and rollback policy

- Work only on a disposable staging copy during development.
- Before installation or update, create and verify a database backup and Panel-directory archive.
- Record the detected Panel version and configuration before changes.
- Abort if expected files differ unexpectedly or compatibility checks fail.
- Track installed files and database migrations so uninstall removes only ATYRO-owned changes.
- Never delete user server data, Wings data, database contents or unrelated Panel files during theme removal.
- Document restoration steps and require the operator to select the intended backup.

## Attribution

Include visible attribution such as **“ATYRO CLOUD — Made by Tanveer”** in project documentation and suitable theme/about surfaces. Attribution must not obscure the interface or misrepresent Pterodactyl's original authorship.

## Current authorization

Stage 0 is planning only. No theme implementation, installer implementation or production changes are authorized yet. Wait for Tanveer's explicit approval before Stage 1.

## Autonomous continuation update — 2026-12-08

Tanveer authorized continuing through the stages without pausing for per-stage approval. The repository now includes a responsive static dashboard preview, a mobile navigation interaction, a restrained black/crimson ambient background, and a non-destructive two-option installer menu. The preview is not connected to Pterodactyl and displays no fabricated server metrics.

### Files added
- `preview/index.html`
- `preview/atyro-preview.css`
- `preview/atyro-preview.js`
- `installer/atyro-installer.sh`
- `docs/INSTALLER-SAFETY.md`

### Honest implementation status
The preview demonstrates the visual direction and responsive layout only. It is not a production Pterodactyl theme. Live server cards, login/2FA page integration, persistent administrator branding settings, secure asset upload endpoints, and real install/rollback are not implemented. The installer intentionally refuses to modify a Panel or install system packages until exact-version integration and staging tests exist.

### Current blocker
The GitHub project repository does not contain the Pterodactyl source tree, and no staging Panel has been provided. Completing the Laravel/React integration safely requires the exact v1.11.x source checkout and a disposable test environment. Never apply the preview directly to a production Panel.
