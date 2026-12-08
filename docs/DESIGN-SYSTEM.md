# ATYRO CLOUD — Design System

**Attribution:** Made by Tanveer  
**Stage:** 1 — Original design system  
**Status:** Foundational tokens authored; integration and visual QA pending.

## Design principles

1. Deep AMOLED black and crimson are the permanent brand direction.
2. Crimson is an accent for primary actions, active states and restrained emphasis—not a full-page background.
3. Surfaces use subtle charcoal separation and quiet borders.
4. Typography prioritizes legibility and hierarchy over decorative styling.
5. Spacing follows a consistent 4px base scale.
6. Motion is brief and restrained; reduced-motion preferences are respected.
7. Accessible focus states and readable contrast must be retained.

## Color tokens

| Token | Hex |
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

## Typography

- Primary family: Inter, with system sans-serif fallbacks.
- Monospaced values: system monospace stack.
- Body text: 1rem with 1.5 line-height.
- Small labels: 0.75rem–0.875rem.
- Page titles: 1.5rem–1.875rem.
- Use weight and spacing to establish hierarchy; avoid excessive uppercase tracking in dense content.

No external font file is bundled in this stage. A later integration stage may use a properly licensed local font or the system fallback.

## Layout and spacing

Use the 4px spacing scale in `theme/tokens/atyro.css`. Standard card padding should generally be 16–24px, with consistent 10–18px corner radii. Avoid fixed widths that cause mobile overflow.

## Surfaces and depth

- Main canvas: AMOLED black.
- Elevated application regions: deep black.
- Cards: charcoal and card-background tokens.
- Borders: low-contrast charcoal border.
- Shadows: restrained black elevation; crimson glow only as a subtle accent.

## Interaction states

- Primary actions use crimson with clear hover/pressed states.
- Keyboard focus uses a visible 2px focus outline.
- Disabled states must remain distinguishable without relying on color alone.
- Respect `prefers-reduced-motion`.

## Theme modes

The CSS defines semantic tokens for dark, light and AMOLED modes. Dark/black-and-crimson remains the official default. Mode switching and persisted administrator settings are not implemented in Stage 1.

## Files

- `theme/tokens/atyro.css`: framework-neutral CSS custom properties and optional surface/focus utility classes.

## Scope boundary

This stage defines the visual language only. It does not yet:
- Import the stylesheet into Pterodactyl.
- Replace or restyle existing Panel components.
- Build dashboard, sidebar, authentication or admin settings pages.
- Add backend persistence, uploads or installer functionality.

Those changes belong to later approved stages.
