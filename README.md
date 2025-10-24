# iOS Project Template (Clean MVVM + UseCase + Protocol | Swift Concurrency / Rx-ready)

This template helps you start production-grade iOS apps fast, with:
- **Architecture**: MVVM + UseCase + Repository, DI container, strict concurrency boundaries.
- **Modularization**: Local Swift Packages (`Domain`, `Data`, `AppCore`), easily reusable across apps.
- **Tooling**: XcodeGen project generation, SwiftLint/SwiftFormat, fastlane, GitHub Actions CI.
- **Makefile**: one-liners (`make setup`, `make generate`, `make build`, `make test`, `make lint`).

> Xcode: 16.4+ (Swift 5.x/Swift 6 strict concurrency compatible)

## Quick Start
```bash
# 1) Install dependencies (XcodeGen, SwiftLint, SwiftFormat)
make setup

# 2) Generate the Xcode project/workspace
make generate

# 3) Open Xcode
open EliTemplate.xcodeproj

# 4) Build & run tests
make build
make test
```

## Modules
- `Domain`: Entities + UseCase contracts.
- `Data`: Repositories + API client (async/await). Implements Domain protocols.
- `AppCore`: Dependency container & shared helpers.
- App target `EliTemplateApp`: SwiftUI example view + ViewModel using UseCase.

## CI/CD
- GitHub Actions: Lint → Build → Test on macOS 14, Xcode 16.4
- `fastlane` skeleton for future distribution/TestFlight.

## Concurrency
- `@MainActor` for UI-bound ViewModel APIs; async boundary when calling UseCases.
- `Data` layer marked nonisolated where appropriate; API calls are async/await.

> Note: Replace the placeholder bundle identifiers and team settings to match your account.
