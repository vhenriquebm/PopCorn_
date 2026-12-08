# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project state

PopCorn is a SwiftUI app that shows a Netflix-style home screen of movies from the TMDB API. There are no tests, no README, no linting config, and no third-party dependencies yet. The git default branch is `main`; the working branch is `master`.

## Architecture: feature-based MVVM-C

Sources live in `PopCorn/PopCorn/`:

- `App/`: `PopCornApp` (`@main`) and `AppCoordinator`, the root coordinator that owns each feature's coordinator.
- `Core/`: code shared across features.
  - `Models/`: API models (e.g. `Movie`).
  - `Services/`: networking (e.g. `MovieService`).
  - `Coordinator/`: the `Coordinator` protocol.
- `Features/<Feature>/`: one folder per feature, each with:
  - `View/`: SwiftUI views.
  - `ViewModel/`: `@Observable @MainActor` view models.
  - `Coordinator/`: the feature's coordinator. It owns the view model, builds the root view, and handles navigation.

Rules:

- Create a separate file for every view, including small subviews (no private nested view structs in another view's file).
- Views never navigate or build other features' views directly. That goes through the coordinator.
- View models call services in `Core/Services` and expose state to views.
- A new feature needs all three subfolders (`View`, `ViewModel`, `Coordinator`).

## Secrets

The TMDB API key lives in `Core/Config/Secrets.swift`, which is git-ignored. `Secrets.swift.example` (committed, not compiled) is the template. Never hardcode keys elsewhere, and never commit `Secrets.swift`.

## Build and run

- Project: `PopCorn.xcodeproj` (scheme `PopCorn`), sources in `PopCorn/`.
- Inside Xcode, prefer the xcode-tools MCP tools (`BuildProject`, `RunProject`, `XcodeRefreshCodeIssuesInFile`, `RenderPreview`) over shell commands.
- From the shell: `xcodebuild -project PopCorn.xcodeproj -scheme PopCorn build`. Add `-destination 'platform=iOS Simulator,name=<device>'` to pick a destination.
- No test target exists yet. When adding one, use the Swift Testing framework for unit tests and XCUIAutomation for UI tests. A single test can be run with `xcodebuild test -only-testing:<Target>/<Suite>/<test>` or the `RunSomeTests` MCP tool.

## Conventions

- Use async/await rather than Combine.
- Xcode project files use synchronized folders: the Xcode workspace paths (e.g. `PopCorn/PopCorn/ContentView.swift`) are not filesystem paths. Use the Xcode MCP read/write tools or the repo-relative paths under `PopCorn/`.
- Keep changes scoped to what was requested.
