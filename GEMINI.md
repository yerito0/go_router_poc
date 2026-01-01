# GEMINI.md

## Project Overview

This is a Flutter project designed as a Proof of Concept (PoC) for the `go_router` package. It demonstrates various complex navigation patterns using a `StatefulShellRoute` to create a tabbed application layout with a bottom navigation bar.

*   **Framework:** Flutter
*   **Language:** Dart
*   **Key Packages:**
    *   `go_router`: The core dependency for declarative routing.
    *   `flutter_lints`: Used for code analysis and style enforcement.

## Directory Structure

*   `lib/`: Contains all the Dart source code for the application.
*   `lib/main.dart`: The main entry point of the application.
*   `lib/navigation/router.dart`: The heart of the PoC. This file defines the `GoRouter` configuration, including all routes and navigation branches.
*   `lib/pages/`: Contains the UI for each screen/page in the application, organized by navigation branch.
*   `lib/widgets/`: Contains reusable widgets, such as the application's navigation bar.
*   `pubspec.yaml`: The project's manifest file, declaring dependencies and metadata.

## Navigation Architecture

The application utilizes a `StatefulShellRoute.indexedStack` to manage persistent state across four main navigation branches, each accessible via a bottom navigation bar.

1.  **Branch A (Home): Linear Navigation**
    *   Demonstrates a simple, nested, linear navigation flow (`/a1` → `a2` → `a3` → `a4`).

2.  **Branch B (Explore): Diamond Navigation**
    *   Features a "diamond" pattern where the navigation path splits and converges. Two different intermediate paths (`/b1/path1` and `/b1/path2`) lead to the same final screen (`final`).

3.  **Branch C (Favorites): Dynamic Path Parameters**
    *   Showcases dynamic routing using path parameters (`/c1/:flowId`). This allows for creating generic screens that render content based on the URL.

4.  **Branch D (Profile): Asymmetric Navigation**
    *   Implements two flows with different depths ("long" vs. "short"). Both flows share a final destination, but the "long" flow includes an extra validation step, demonstrating routes with varying complexity and length.

## Building and Running

1.  **Get Dependencies:**
    *   `flutter pub get`

2.  **Run the Application:**
    *   `flutter run`

3.  **Run Tests:**
    *   `flutter test`
    *   _(Note: No tests currently exist in the `test` directory.)_

## Development Conventions

The project adheres to the standard style guide and best practices enforced by the `flutter_lints` package.
