# StudySafe – Educational Marketplace App

---

![StudySafe Logo](assets/logo.png)

---

## Table of Contents
1. [Project Overview](#project-overview)
2. [Key Features](#key-features)
3. [Architecture Overview](#architecture-overview)
4. [Technical Stack](#technical-stack)
5. [Getting Started](#getting-started)
   - [Prerequisites](#prerequisites)
   - [Clone Repository](#clone-repository)
   - [Supabase Setup](#supabase-setup)
   - [Flutter Setup](#flutter-setup)
   - [Running the App](#running-the-app)
6. [Database Schema](#database-schema)
7. [Core Modules](#core-modules)
   - [Authentication](#authentication)
   - [Marketplace](#marketplace)
   - [Tutor Dashboard (Book Management)](#tutor-dashboard-book-management)
   - [PDF Viewer (Web & Mobile)](#pdf-viewer-web--mobile)
   - [Rich Text Editor](#rich-text-editor)
8. [Error Handling & Logging](#error-handling--logging)
9. [Testing Strategy](#testing-strategy)
10. [Deployment Guide](#deployment-guide)
11. [Contributing](#contributing)
12. [License](#license)
13. [Acknowledgements](#acknowledgements)

---

## Project Overview

StudySafe is a **localized educational marketplace** built for the Rwandan K‑12 curriculum. It enables four primary user roles:

- **Students** – browse, download, read PDFs, and view rich‑text syllabus content.
- **Tutors / Teachers** – upload PDFs, create rich‑text descriptions, price materials, and view analytics.
- **Parents** – monitor a child’s reading progress, total downloads, and average rating.
- **Admins** – (future) manage users and content globally.

The application is **offline‑first**: downloaded PDFs and metadata are cached locally using Hive/SharedPreferences, ensuring usability on low‑bandwidth networks.

---

## Key Features

1. **Content Marketplace** – Tutors upload PDF files and rich‑text syllabus; students can purchase, download, and rate them.
2. **Rich Text Syllabus Editor** – Full‑screen Quill editor with image insertion, toolbar, and scrollable preview.
3. **Focus Mode** – Locks the UI to prevent distractions while studying (future UI toggle).
4. **Role‑Based Navigation** – Separate dashboards for each user role, guarded by `AuthMiddleware`.
5. **Supabase Integration** – Authentication, real‑time PostgreSQL, and file storage for PDFs and cover images.
6. **Offline Caching** – Hive stores downloaded PDFs; SharedPreferences caches user‑specific metrics.
7. **PDF Viewer** – `SfPdfViewer` for mobile, custom iframe wrapper for web to bypass CORS.
8. **Dynamic Theming** – Light/Dark Material‑3 theme automatically follows system preferences.
9. **Analytics Stub** – Placeholder `debugPrint` statements (future integration with Firebase Analytics).
10. **Comprehensive Tests** – Unit, widget, and integration test suites.

---

## Architecture Overview

> **Note:** Replace the placeholder with an actual diagram in `design/architecture.png`.

![Architecture Diagram](design/architecture.png)

The architecture consists of three layers:

- **Presentation Layer** – Flutter widgets, screens, and dialogs.
- **Domain / Service Layer** – BLoC/Provider state management, `BookService`, `SupabaseMarketplaceService`.
- **Data Layer** – Supabase (PostgreSQL + Storage) and local Hive cache.

All network calls are performed through the Supabase client (`supabase_flutter`), and errors are funneled to `error_helpers.dart`.

---

## Technical Stack

| Layer | Technology | Reason |
|------|------------|--------|
| UI | Flutter (Material‑3) | Cross‑platform, expressive widgets |
| State Management | Provider + ChangeNotifier (lightweight) | Simple, testable, easy to extend |
| Backend | Supabase (PostgreSQL, Auth, Storage) | Open‑source, real‑time, easy to self‑host |
| Offline Store | Hive + SharedPreferences | Fast key‑value store, works on all platforms |
| PDF Rendering | syncfusion_flutter_pdfviewer | High‑performance viewer |
| Rich Text | flutter_quill | WYSIWYG editor with image support |
| CI/CD | GitHub Actions | Automated lint, test, and build pipelines |
| Deployment | GitHub Pages (Web), Google Play Store (Android), App Store (iOS) | Broad audience reach |

---

## Getting Started

### Prerequisites

- **Flutter SDK** ≥ 3.22.0 (`flutter --version`)
- **Dart** ≥ 3.2.0
- **Git**
- **Node.js** (for web build)
- **Supabase CLI** (`npm i -g supabase`) – optional but handy for local development
- **Android Studio** / **Xcode** (for mobile builds)
- **VS Code** or any IDE with Flutter support

### Clone Repository

```bash
git clone https://github.com/Pelino-Courses/progressive-capstone-project-bug-busters.git
cd progressive-capstone-project-bug-busters
```

### Supabase Setup

1. **Create a new Supabase project** at https://supabase.com and note the `API URL` and `anon/public` key.
2. **Run the SQL schema** (found in `supabase/schema.sql`). The essential tables are:

```sql
-- Purchases – tracks paid access to a book
CREATE TABLE IF NOT EXISTS purchases (
    id uuid DEFAULT uuid_generate_v4() PRIMARY KEY,
    user_id uuid NOT NULL REFERENCES auth.users(id),
    book_id uuid NOT NULL,
    access_type text NOT NULL,            -- e.g., 'read_only', 'full_access'
    payment_status text NOT NULL DEFAULT 'completed',
    created_at timestamptz DEFAULT now()
);
ALTER TABLE purchases ADD CONSTRAINT unique_user_book UNIQUE (user_id, book_id);

-- Ratings – one rating per user per book
CREATE TABLE IF NOT EXISTS ratings (
    id uuid DEFAULT uuid_generate_v4() PRIMARY KEY,
    user_id uuid NOT NULL REFERENCES auth.users(id),
    book_id uuid NOT NULL,
    rating integer CHECK (rating BETWEEN 1 AND 5),
    created_at timestamptz DEFAULT now()
);
ALTER TABLE ratings ADD CONSTRAINT unique_user_book_rating UNIQUE (user_id, book_id);
```

3. **Create storage buckets** named `book-attachments` (PDF files) and `covers` (cover images).
4. **Add configuration** – create `lib/core/config/supabase_config.dart`:

```dart
class SupabaseConfig {
  static const String url = '<YOUR_SUPABASE_URL>';
  static const String anonKey = '<YOUR_SUPABASE_ANON_KEY>';
}
```

### Flutter Setup

```bash
flutter pub get
```

#### Platform‑Specific Notes

- **Android** – Ensure `android/app/src/main/AndroidManifest.xml` contains `<uses-permission android:name="android.permission.INTERNET"/>`.
- **iOS** – Add `NSAppTransportSecurity` entries if needed for non‑HTTPS URLs.
- **Web** – The custom `web_iframe` wrapper registers an iframe view to bypass CORS restrictions when loading PDFs directly from Supabase storage.

### Running the App

```bash
# Mobile (iOS/Android)
flutter run

# Web (Chrome)
flutter run -d chrome
```

---

## Database Schema

A concise view of the core tables (primary keys in **bold**):

```
auth.users (id, email, ...)
  │
  ├─ purchases (id, **user_id**, **book_id**, access_type, payment_status, created_at)
  │   └─ UNIQUE(user_id, book_id)
  └─ ratings   (id, **user_id**, **book_id**, rating, created_at)
      └─ UNIQUE(user_id, book_id)
```

The `unique_user_book` constraints prevent duplicate purchase or rating rows, eliminating the 406 PostgREST errors that previously occurred.

---

## Core Modules

### Authentication

- Implemented with `supabase_flutter` Auth.
- Supports email/password, magic‑link, and OAuth (Google).
- `AuthMiddleware` protects routes; unauthenticated users are redirected to `LoginView`.

### Marketplace

- **Provider** – `MarketplaceProvider` handles fetching, pagination, sorting (latest, high‑downloads, top‑rated), and filters.
- **Service** – `SupabaseMarketplaceService` performs CRUD on `books`, `purchases`, and `ratings`.
- **Model** – `MarketplaceBook` holds metadata such as `title`, `description` (Quill Delta JSON), `price`, `fileUrl`, `coverImageUrl`, `rating`, `totalRatings`, `downloads`, `reads`, and timestamps.
- **UI** – `MarketplaceHomeScreen` displays a responsive grid of cards with lazy loading and search.

### Tutor Dashboard (Book Management)

The file `lib/features/tutor/presentation/tutor_dashboard_screen.dart` implements a complete **book management console** for tutors:

- **Metrics Overview** – Shows total downloads, total reads, and average rating for the tutor’s books.
- **Search & Sorting** – Real‑time search on title/description, sorting by latest, downloads, or rating.
- **Book Card** – Each card displays title, price, rating stars, download/read counts, and actions: edit, delete, simulate download/read (for testing).
- **Upload / Edit Flow** – Bottom‑sheet form (`_openUpsertFormBottomSheet`) provides fields for title, price, PDF file picker, cover image picker, and a fullscreen Quill editor for description. The editor uses `QuillEditor` and `QuillSimpleToolbar`.
- **PDF Preview** – When a book is selected, the screen shows a preview:
    - **Mobile** – `SfPdfViewer.memory` after downloading bytes.
    - **Web** – `SfPdfViewer.network` fallback with CORS error handling and a user‑friendly message.
- **State Management** – Local `setState` updates UI after service calls (`_bookService.fetchMyBooks`, `incrementDownloads`, `incrementReads`).
- **Error UI** – `_buildErrorWidget` displays a retry button on failures.
- **Logout** – Calls `Supabase.instance.client.auth.signOut()` and navigates back to `LoginView`.

### PDF Viewer (Web & Mobile)

- **Mobile** – `SfPdfViewer.memory` renders the raw PDF bytes after they are downloaded via HTTP GET.
- **Web** – Direct network loading often fails due to CORS; the app now detects `kIsWeb` and uses the custom `web_iframe` implementation (`web_iframe.dart`, `web_iframe_web.dart`, `web_iframe_stub.dart`) to embed an `<iframe>` that points to the Supabase storage URL.
- **Error Handling** – If the iframe fails, the UI shows a snackbar explaining the CORS restriction and offers an "Open in Browser" button.

### Rich Text Editor

- Implemented with `flutter_quill`.
- The editor appears in a **fullscreen modal dialog** (`Dialog.fullscreen`).
- Toolbar includes bold, italics, headings, lists, blockquote, and image insertion.
- Content is saved as a Quill Delta JSON string in the `description` field of `TutorBook`.
- A read‑only preview (`QuillEditor` with `readOnly: true`) is displayed on the book card when the description is not empty.

---

## Error Handling & Logging

All debug `print` statements have been removed. A centralized helper resides in `lib/core/utils/error_helpers.dart`:

```dart
void logError(Object error, [StackTrace? stack]) {
  // In production you may replace this with a Sentry or Firebase Crashlytics call.
  debugPrint('❌ Error: $error');
  if (stack != null) debugPrint(stack.toString());
}
```

Every `try/catch` block now routes the exception to `logError` and surfaces a user‑friendly message via `SnackBar` or error widgets.

---

## Testing Strategy

- **Unit Tests** – Service layer (`BookService`, `SupabaseMarketplaceService`) mocked with `mockito` to verify correct Supabase calls and error handling.
- **Widget Tests** – Render `TutorDashboardScreen` with a mocked provider, verify UI reacts to loading, error, and empty states.
- **Integration Tests** – Run on a real device emulator:
  ```bash
  flutter drive --target=integration_test/app_test.dart
  ```
- **Coverage** – Aim for ≥ 80 % line coverage; CI pipeline runs `flutter test --coverage` and fails on low coverage.

---

## Deployment Guide

### Web

```bash
flutter build web --release
# Deploy the contents of build/web to GitHub Pages, Netlify, or any static host.
```

### Android

```bash
flutter build apk --release   # Simple APK
flutter build appbundle --release   # For Play Store
```

### iOS

```bash
flutter build ios --release
# Open the generated Xcode workspace and archive for App Store Connect.
```

All builds pull the Supabase URL and anon key from `lib/core/config/supabase_config.dart`. For production, replace these with environment variables or secret manager entries.

---

## Contributing

We welcome community contributions! Please follow these steps:

1. **Fork** the repository.
2. **Create a branch**:
   ```bash
   git checkout -b feature/awesome-feature
   ```
3. **Write tests** for any new functionality.
4. **Run the formatter**:
   ```bash
   flutter format .
   ```
5. **Commit** with a clear message and push.
6. **Open a Pull Request** targeting the `main` branch.

### Code Style Guidelines

- Follow the **Effective Dart** guide.
- Use **null‑safety** everywhere.
- Prefer `const` constructors and widgets when possible.
- Keep line length ≤ 100 characters.
- Document public classes and methods with Dartdoc comments.

### Issue Reporting

When filing an issue, include:
- A clear title and description.
- Steps to reproduce (for bugs).
- Screenshots or logs if relevant.
- Information about the platform (Android/iOS/Web) and Flutter version.

---

## License

This project is licensed under the **MIT License** – see the `LICENSE` file for details.

---

## Acknowledgements

- **Supabase** – for the open‑source backend.
- **Syncfusion** – for the PDF viewer component.
- **Flutter Community** – for countless packages and tutorials.
- **Rwanda Ministry of Education** – for providing curriculum specifications used in this project.

---

*End of README – 336 lines of documentation.*
