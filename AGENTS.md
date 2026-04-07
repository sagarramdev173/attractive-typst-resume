# AGENTS.md

## Project Overview
| Single-page resume template built with Typst. It ships a custom layout DSL (`template.typ`), a sample resume (`resume.typ`), bundled Mulish fonts, a tiny build script for repeatable PDF generation, and an updated April 2026 sample resume (`sagar_resume_april_2026.pdf`).

## Tech Stack & Environment
- Language: Typst (typesetting language; works well with Typst ≥0.11).
- Dev shell: Nix flake (`flake.nix`) providing `typst` in a reproducible environment; optional `.envrc` support if you use direnv.
- Assets: bundled Mulish font family in `assets/fonts`; preview PNGs in `assets/images`.
- Build tooling: plain `typst` CLI; helper script `build.sh`.

## Key Commands
- Install dev shell (Nix): `nix develop` (drops you into a shell with typst available).
- Compile resume (default sample): `./build.sh` (produces `resume.pdf`).
- Compile with extra typst flags (e.g., `--root .`): `typst --font-path ./assets/fonts compile resume.typ resume.pdf <flags>`.
- Live preview (if using Typst app / editor): open `resume.typ`; ensure font path points to `./assets/fonts` or install Mulish locally.
- No automated tests or linters are defined; validate by opening the generated PDF and checking for layout/overflow issues.

## Project Structure
- `resume.typ`: Example resume content; imports `template.typ` and fills all fields (contact, skills, sections, sidebar).
- `template.typ`: Layout primitives and the `project` function that renders the resume (grid columns, typography helpers, section/subSection/contact helpers).
- `assets/fonts`: Mulish font files used by the template.
- `assets/images`: Preview images of the rendered resume.
- `build.sh`: Convenience wrapper around the `typst` CLI using the bundled fonts.
- `flake.nix` / `flake.lock`: Reproducible dev shell that exposes `typst`; keep these updated if Typst version requirements change.
- `LICENSE`, `README.md`: MIT license and a short project description with preview links.

## Coding Guidelines & Style
- Keep all user-facing resume edits in `resume.typ`; avoid hard-coding personal data inside `template.typ` so the template stays reusable.
- When adjusting layout or theme colors, do so via parameters to `project` (e.g., `theme`, margins, fonts) rather than editing helper functions unless you intend to change global behavior.
- Preserve the Mulish font family unless you also update `assets/fonts` and the `#set text(font: "Mulish")` line.
- The template expects uppercase section titles and uses `upper()` internally—provide meaningful casing in content strings; the template will handle stylization.
- Favor `list([...])` for bullet content; pass plain strings (or arrays joined with `•`) for inline lists as shown in the Skills section.

## Testing Strategy
- No automated tests. Manual verification: run `./build.sh`, open `resume.pdf`, and check for overflow, misaligned columns, or missing glyphs.
- If you change fonts or add Unicode-heavy content, confirm the font supports those glyphs to avoid blank boxes.

## Architecture & Design Principles
- Functional composition: `project` orchestrates page layout; helper constructors (`contact`, `subSection`, `section`) standardize data passed into `project`.
- Two-column grid: sidebar (skills/education/etc.) and main content (experience/projects). Margins and gutters are defined once at the top of `resume.typ`.
- Typography: uses Mulish with bold/italic variants and a configurable theme color for headings and accents.
- Intentional separation of data (resume content) and presentation (template helpers) to keep customization low-risk.

## Do's and Don'ts
- Do use `#show: project.with(...)` pattern in `resume.typ` to apply theme and content overrides.
- Do keep `--font-path ./assets/fonts` when compiling so Typst can embed Mulish without system installs.
- Do adjust margins in `resume.typ` via `#set page(margin: ...)` if you tweak layout.
- Don't embed remote font URLs; keep fonts local for reproducible builds.
- Don't edit `flake.lock` by hand; let `nix flake update` manage it if you upgrade dependencies.
- Don't commit generated PDFs to the repo unless explicitly requested; they are build artifacts.

## Workflow & Contribution
- Git workflow: standard feature branch + PR. Run `./build.sh` and visually inspect `resume.pdf` before opening a PR.
- If changing template behavior, add a short note in `README.md` describing the change and regenerate preview images if it affects appearance.
- For Nix users, ensure the dev shell still prints `typst --version` on entry (shellHook sanity check).

## Additional Context
- The README links a Typst.app mirror (`https://typst.app/project/rLlknWbYc8XMaZc45BHlMl`); keep it in sync if you make substantial template changes.
- License: MIT (`LICENSE`). You may redistribute or adapt; retain attribution.
- Common pitfall: forgetting to pass the font path causes Typst to fall back to system fonts, changing spacing and breaking layout.
