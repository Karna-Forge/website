# Repository Guidelines

## Project Structure & Module Organization
- Flutter web app. Key paths:
  - `lib/` app code (`main.dart` entry).
  - `web/` static web assets (`index.html`, `manifest.json`, `CNAME`, `karna.jpg`).
  - `pubspec.yaml` dependencies and assets.
- The legacy static page lives at `web/legacy_index.html` for reference.

## Build, Test, and Development Commands
- Install Flutter, then:
  - `flutter pub get` fetch dependencies.
  - `flutter run -d chrome` run locally (hot reload).
  - `flutter build web --release` production build to `build/web/`.
- Deploy GitHub Pages by publishing `build/web/` (ensure `CNAME` is present).

## Coding Style & Naming Conventions
- Dart style: follow `flutter_lints`. Run `dart format .` before PRs.
- Widgets: small, composable; prefer `const` constructors.
- Files: lowercase_with_underscores (e.g., `landing_page.dart`).
- Assets: prefer placing static files under `web/` for direct inclusion; reference via `pubspec.yaml` if bundled as Flutter assets.

## Testing Guidelines
- Add widget or unit tests in `test/` (if introduced later).
- Manual checks each change:
  - Run in Chrome; check console is clean.
  - Verify responsive layout and accessibility (contrast, focus, semantics).
  - Confirm external links open in a new tab.

## Commit & Pull Request Guidelines
- Conventional Commits (`feat:`, `fix:`, `docs:`, `chore:`, etc.).
- Scope small, descriptive commits; reference issues (e.g., `#123`).
- PRs: summary, linked issue, screenshots (mobile/desktop), and local run steps.

## Security & Configuration Tips
- Keep `web/CNAME` for the custom domain.
- Do not commit secrets or API keys.
- Limit third‑party scripts; always use HTTPS.

## Agent-Specific Notes
- When modifying UI, keep `karna.jpg` or replacements optimized.
- If adding packages, update `pubspec.yaml` and run `flutter pub get`.
