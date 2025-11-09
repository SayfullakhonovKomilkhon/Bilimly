# System Patterns - Bilimly Flutter Architecture

## Application Architecture
```
lib/
├── main.dart
├── app/
│   ├── app.dart
│   ├── router.dart
│   └── theme.dart
├── core/
│   ├── constants/
│   ├── services/
│   └── utils/
├── features/
│   ├── auth/
│   ├── courses/
│   ├── categories/
│   └── profile/
└── shared/
    ├── widgets/
    ├── models/
    └── providers/
```

## Design Patterns

### 1. Feature-First Organization
Each feature (auth, courses, etc.) contains:
- `models/` - Data models
- `providers/` - State management
- `screens/` - UI screens
- `widgets/` - Feature-specific widgets
- `services/` - Feature-specific business logic

### 2. Provider Pattern
```dart
class CourseProvider extends ChangeNotifier {
  List<Course> _courses = [];
  bool _isLoading = false;
  
  List<Course> get courses => _courses;
  bool get isLoading => _isLoading;
  
  Future<void> fetchCourses() async {
    _isLoading = true;
    notifyListeners();
    // API call logic
    _isLoading = false;
    notifyListeners();
  }
}
```

### 3. Repository Pattern
```dart
abstract class CourseRepository {
  Future<List<Course>> getCourses();
  Future<Course> getCourseById(String id);
}

class ApiCourseRepository implements CourseRepository {
  final ApiService _apiService;
  // Implementation
}
```

## Key Architectural Decisions

### State Management
- **Provider** for app-wide state
- **StatefulWidget** for local UI state
- **ChangeNotifier** for business logic

### Navigation
- **GoRouter** for type-safe routing
- Deep linking support
- Route guards for auth protection

### Data Flow
1. UI triggers action in Provider
2. Provider calls Repository
3. Repository fetches from API/Database
4. Data flows back to UI via Provider
5. UI rebuilds automatically

## Design System
- Consistent color scheme matching original
- Custom typography using Google Fonts
- Reusable widget components
- Material Design 3 principles

