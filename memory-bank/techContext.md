# Technical Context - Bilimly Flutter App

## Technology Stack
- **Framework**: Flutter 3.16+
- **Language**: Dart 3.0+
- **Platform**: Android (API 21+) & iOS (12.0+)

## Architecture
- **Pattern**: MVVM with Provider
- **Navigation**: GoRouter for declarative routing
- **State Management**: Provider + ChangeNotifier
- **Data Layer**: Local SQLite + REST API simulation

## Key Dependencies
```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.1
  go_router: ^12.1.3
  http: ^1.1.0
  sqflite: ^2.3.0
  shared_preferences: ^2.2.2
  supabase_flutter: ^2.10.3  # NEW - Complete backend solution
  cached_network_image: ^3.3.0
  flutter_localizations:
    sdk: flutter
  intl: ^0.18.1
  google_fonts: ^6.1.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
```

## Development Environment
- **IDE**: VS Code / Android Studio
- **SDK**: Flutter stable channel
- **Testing**: Unit tests + Widget tests
- **CI/CD**: GitHub Actions for automated builds

## Backend Integration - Supabase
- **Database**: PostgreSQL via Supabase
- **Authentication**: Supabase Auth with JWT
- **Storage**: Supabase Storage for media files
- **Real-time**: WebSocket subscriptions for chat and presence
- **API**: Auto-generated REST and GraphQL APIs
- **Row Level Security**: Database-level authorization
- **40+ Tables**: Complete schema integration
- **Offline-first**: Local caching with sync capabilities

## Performance Considerations
- Lazy loading for course lists
- Image caching and compression
- Efficient state management
- Memory optimization for large datasets

