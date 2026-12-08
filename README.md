# PopCorn_

A SwiftUI app with a Netflix-style home screen that shows movies from [The Movie Database (TMDB)](https://www.themoviedb.org/).

## Features

- Full-bleed featured movie at the top of the screen
- Horizontal poster rows: Popular, Top Rated, Upcoming and Now Playing
- Dark UI, loading state, and an error state with retry

## Requirements

- Xcode
- A free TMDB API key ([get one here](https://www.themoviedb.org/settings/api))

## Setup

The API key is not stored in the repository. After cloning:

1. Copy the template:

   ```sh
   cp PopCorn/Core/Config/Secrets.swift.example PopCorn/Core/Config/Secrets.swift
   ```

2. Open `PopCorn/Core/Config/Secrets.swift` and replace `YOUR_TMDB_API_KEY` with your key.
3. Open `PopCorn.xcodeproj` in Xcode, select the `PopCorn` scheme and run.

`Secrets.swift` is git-ignored, so your key won't be committed.

## Architecture

Feature-based MVVM-C, with all sources under `PopCorn/`:

```
App/                  App entry point and root coordinator
Core/
  Config/             Secrets (git-ignored) and its template
  Coordinator/        Coordinator protocol
  Models/             API models
  Services/           Networking
Features/<Feature>/
  View/               SwiftUI views (one file per view)
  ViewModel/          Observable view models
  Coordinator/        Builds the feature's views and handles navigation
```

## Tech

- SwiftUI, Observation (`@Observable`), async/await
- No third-party dependencies

## Credits

This product uses the TMDB API but is not endorsed or certified by TMDB.
