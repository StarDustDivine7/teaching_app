# Design Document: Flutter UI Application

## Overview

This design document specifies the technical architecture and implementation details for a modern, production-level Flutter UI application that runs on Web, Android, and iOS platforms. The application provides 15 distinct screens with a comprehensive Material 3 design system, light/dark theme support, responsive layouts, and a feature-first architecture.

### Key Design Decisions

**Architecture Pattern**: Feature-first modular architecture with clear separation of concerns
- Organizes code by features rather than technical layers
- Each feature module is self-contained with its own screens, widgets, and models
- Shared components and design system are separated into common modules
- Enables better scalability and team collaboration

**Navigation**: GoRouter for declarative routing
- Type-safe navigation with named routes
- Built-in deep linking support for all platforms
- Supports nested navigation and route guards
- Integrates well with Flutter's declarative UI paradigm

**State Management**: Provider pattern with ChangeNotifier
- Simple, built-in Flutter solution requiring no additional dependencies
- Sufficient for UI state and theme management
- Easy to test and understand
- Can be upgraded to Riverpod if complexity increases

**Design System**: Material 3 (Material You) implementation
- Latest Material Design specification with dynamic color schemes
- Built-in support in Flutter 3.x
- Provides comprehensive component library
- Supports light/dark themes out of the box

**Responsive Design**: LayoutBuilder with breakpoint-based layouts
- Mobile: < 600px width
- Tablet: 600px - 1200px width
- Desktop: > 1200px width
- Adaptive navigation (bottom bar on mobile, side rail on desktop)

## Architecture

### Project Structure

```
lib/
├── main.dart                          # Application entry point
├── app/
│   ├── app.dart                       # Root application widget
│   ├── router/
│   │   ├── app_router.dart           # GoRouter configuration
│   │   └── route_names.dart          # Named route constants
│   └── providers/
│       └── theme_provider.dart       # Theme state management
├── core/
│   ├── design_system/
│   │   ├── theme/
│   │   │   ├── app_theme.dart        # Theme configuration
│   │   │   ├── color_schemes.dart    # Material 3 color schemes
│   │   │   └── text_theme.dart       # Typography definitions
│   │   ├── tokens/
│   │   │   ├── spacing.dart          # Spacing scale
│   │   │   ├── radius.dart           # Border radius values
│   │   │   └── elevation.dart        # Elevation levels
│   │   └── breakpoints.dart          # Responsive breakpoints
│   ├── widgets/
│   │   ├── buttons/
│   │   │   ├── primary_button.dart
│   │   │   ├── secondary_button.dart
│   │   │   └── text_button.dart
│   │   ├── inputs/
│   │   │   └── app_text_field.dart
│   │   ├── cards/
│   │   │   └── app_card.dart
│   │   ├── lists/
│   │   │   └── app_list_tile.dart
│   │   ├── navigation/
│   │   │   ├── adaptive_navigation_bar.dart
│   │   │   └── navigation_destination.dart
│   │   ├── feedback/
│   │   │   ├── loading_indicator.dart
│   │   │   ├── empty_state.dart
│   │   │   └── error_state.dart
│   │   ├── avatars/
│   │   │   └── user_avatar.dart
│   │   ├── badges/
│   │   │   └── notification_badge.dart
│   │   └── dialogs/
│   │       └── app_dialog.dart
│   ├── utils/
│   │   ├── validators.dart           # Form validation utilities
│   │   └── responsive_helper.dart    # Responsive layout utilities
│   └── constants/
│       └── app_constants.dart        # Application-wide constants
├── features/
│   ├── splash/
│   │   ├── presentation/
│   │   │   └── splash_screen.dart
│   │   └── providers/
│   │       └── splash_provider.dart
│   ├── onboarding/
│   │   ├── presentation/
│   │   │   ├── onboarding_screen.dart
│   │   │   └── widgets/
│   │   │       ├── onboarding_page.dart
│   │   │       └── page_indicator.dart
│   │   ├── models/
│   │   │   └── onboarding_page_model.dart
│   │   └── data/
│   │       └── onboarding_data.dart
│   ├── auth/
│   │   ├── presentation/
│   │   │   ├── login_screen.dart
│   │   │   ├── signup_screen.dart
│   │   │   └── forgot_password_screen.dart
│   │   ├── providers/
│   │   │   └── auth_provider.dart
│   │   └── models/
│   │       └── user_model.dart
│   ├── home/
│   │   ├── presentation/
│   │   │   ├── home_screen.dart
│   │   │   └── widgets/
│   │   │       ├── dashboard_card.dart
│   │   │       └── welcome_header.dart
│   │   ├── models/
│   │   │   └── dashboard_item_model.dart
│   │   └── data/
│   │       └── home_data.dart
│   ├── explore/
│   │   ├── presentation/
│   │   │   ├── explore_screen.dart
│   │   │   └── widgets/
│   │   │       ├── content_grid.dart
│   │   │       └── filter_chips.dart
│   │   ├── models/
│   │   │   └── content_model.dart
│   │   ├── providers/
│   │   │   └── explore_provider.dart
│   │   └── data/
│   │       └── explore_data.dart
│   ├── content/
│   │   ├── presentation/
│   │   │   ├── content_detail_screen.dart
│   │   │   ├── create_content_screen.dart
│   │   │   └── widgets/
│   │   │       ├── content_header.dart
│   │   │       └── action_buttons.dart
│   │   ├── models/
│   │   │   └── content_model.dart
│   │   └── providers/
│   │       └── content_provider.dart
│   ├── profile/
│   │   ├── presentation/
│   │   │   ├── user_profile_screen.dart
│   │   │   ├── edit_profile_screen.dart
│   │   │   └── widgets/
│   │   │       ├── profile_header.dart
│   │   │       └── profile_stats.dart
│   │   ├── models/
│   │   │   └── profile_model.dart
│   │   ├── providers/
│   │   │   └── profile_provider.dart
│   │   └── data/
│   │       └── profile_data.dart
│   ├── notifications/
│   │   ├── presentation/
│   │   │   ├── notifications_screen.dart
│   │   │   └── widgets/
│   │   │       └── notification_tile.dart
│   │   ├── models/
│   │   │   └── notification_model.dart
│   │   └── data/
│   │       └── notifications_data.dart
│   ├── settings/
│   │   ├── presentation/
│   │   │   ├── settings_screen.dart
│   │   │   └── widgets/
│   │   │       ├── settings_tile.dart
│   │   │       └── theme_switcher.dart
│   │   └── providers/
│   │       └── settings_provider.dart
│   ├── search/
│   │   ├── presentation/
│   │   │   ├── search_screen.dart
│   │   │   └── widgets/
│   │   │       └── search_result_tile.dart
│   │   ├── providers/
│   │   │   └── search_provider.dart
│   │   └── data/
│   │       └── search_data.dart
│   └── bookmarks/
│       ├── presentation/
│       │   ├── bookmarks_screen.dart
│       │   └── widgets/
│       │       └── bookmark_tile.dart
│       ├── models/
│       │   └── bookmark_model.dart
│       ├── providers/
│       │   └── bookmarks_provider.dart
│       └── data/
│           └── bookmarks_data.dart
└── generated/
    └── assets.gen.dart                # Generated asset references
```

### Architectural Layers

**Presentation Layer**
- Screen widgets that compose the UI
- Stateless widgets for static content
- StatefulWidgets only when local state is needed
- Consumes providers for application state

**Provider Layer**
- ChangeNotifier classes for state management
- Handles business logic and state transitions
- Notifies listeners of state changes
- Isolated from UI implementation details

**Data Layer**
- Dummy data providers
- Model classes with immutable data structures
- Data transformation and mapping logic

**Core Layer**
- Design system components
- Shared utilities and helpers
- Application-wide constants
- Reusable widgets

### Design Patterns

**Provider Pattern**
- Used for theme management, authentication state, and feature-specific state
- Providers are registered at appropriate levels in the widget tree
- Consumers rebuild only when relevant state changes

**Repository Pattern**
- Data layer abstracts data sources (currently dummy data)
- Enables future migration to real APIs without changing business logic
- Provides consistent interface for data access

**Factory Pattern**
- Used for creating theme configurations
- Generates responsive layouts based on screen size
- Creates platform-specific widgets when needed

**Observer Pattern**
- ChangeNotifier/Provider implements observer pattern
- Widgets observe state changes and rebuild accordingly
- Decouples state management from UI

## Components and Interfaces

### Core Widgets

**AdaptiveNavigationBar**
```dart
class AdaptiveNavigationBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;
  final List<NavigationDestination> destinations;
  
  // Renders NavigationBar on mobile
  // Renders NavigationRail on desktop
  // Adapts based on screen width breakpoints
}
```

**AppTextField**
```dart
class AppTextField extends StatelessWidget {
  final String? label;
  final String? hint;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool obscureText;
  final TextInputType? keyboardType;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  
  // Material 3 styled text field
  // Built-in validation support
  // Accessible with semantic labels
}
```

**PrimaryButton**
```dart
class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;
  
  // Material 3 FilledButton style
  // Loading state with progress indicator
  // Disabled state handling
}
```

**LoadingIndicator**
```dart
class LoadingIndicator extends StatelessWidget {
  final String? message;
  final double? size;
  
  // Centered circular progress indicator
  // Optional loading message
  // Respects theme colors
}
```

**EmptyState**
```dart
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final Widget? action;
  
  // Centered empty state layout
  // Icon, title, message, and optional CTA
  // Consistent styling across features
}
```

### Navigation Interface

**AppRouter (GoRouter)**
```dart
final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      name: RouteNames.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      name: RouteNames.onboarding,
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/login',
      name: RouteNames.login,
      builder: (context, state) => const LoginScreen(),
    ),
    // ... additional routes
    ShellRoute(
      builder: (context, state, child) => MainShell(child: child),
      routes: [
        GoRoute(
          path: '/home',
          name: RouteNames.home,
          builder: (context, state) => const HomeScreen(),
        ),
        // ... main app routes with navigation bar
      ],
    ),
  ],
);
```

### Theme Interface

**ThemeProvider**
```dart
class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  
  ThemeMode get themeMode => _themeMode;
  
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  
  Future<void> toggleTheme() async {
    _themeMode = _themeMode == ThemeMode.light 
        ? ThemeMode.dark 
        : ThemeMode.light;
    await _saveThemePreference();
    notifyListeners();
  }
  
  Future<void> loadThemePreference() async {
    // Load from SharedPreferences
  }
  
  Future<void> _saveThemePreference() async {
    // Save to SharedPreferences
  }
}
```

**AppTheme**
```dart
class AppTheme {
  static ThemeData lightTheme() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: lightColorScheme,
      textTheme: textTheme,
      // ... additional theme properties
    );
  }
  
  static ThemeData darkTheme() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: darkColorScheme,
      textTheme: textTheme,
      // ... additional theme properties
    );
  }
}
```

### Responsive Layout Interface

**ResponsiveHelper**
```dart
class ResponsiveHelper {
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 1200;
  
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < mobileBreakpoint;
  }
  
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= mobileBreakpoint && width < tabletBreakpoint;
  }
  
  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= tabletBreakpoint;
  }
  
  static T responsive<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    required T desktop,
  }) {
    if (isDesktop(context)) return desktop;
    if (isTablet(context)) return tablet ?? mobile;
    return mobile;
  }
}
```

## Data Models

### User Model
```dart
class UserModel {
  final String id;
  final String name;
  final String email;
  final String? bio;
  final String? avatarUrl;
  final int contentCount;
  final int followerCount;
  
  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.bio,
    this.avatarUrl,
    this.contentCount = 0,
    this.followerCount = 0,
  });
  
  UserModel copyWith({
    String? name,
    String? email,
    String? bio,
    String? avatarUrl,
    int? contentCount,
    int? followerCount,
  }) {
    return UserModel(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      bio: bio ?? this.bio,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      contentCount: contentCount ?? this.contentCount,
      followerCount: followerCount ?? this.followerCount,
    );
  }
}
```

### Content Model
```dart
class ContentModel {
  final String id;
  final String title;
  final String description;
  final String authorId;
  final String authorName;
  final String? authorAvatar;
  final DateTime createdAt;
  final String? imageUrl;
  final List<String> tags;
  final bool isBookmarked;
  
  const ContentModel({
    required this.id,
    required this.title,
    required this.description,
    required this.authorId,
    required this.authorName,
    this.authorAvatar,
    required this.createdAt,
    this.imageUrl,
    this.tags = const [],
    this.isBookmarked = false,
  });
  
  ContentModel copyWith({
    bool? isBookmarked,
  }) {
    return ContentModel(
      id: id,
      title: title,
      description: description,
      authorId: authorId,
      authorName: authorName,
      authorAvatar: authorAvatar,
      createdAt: createdAt,
      imageUrl: imageUrl,
      tags: tags,
      isBookmarked: isBookmarked ?? this.isBookmarked,
    );
  }
}
```

### Notification Model
```dart
class NotificationModel {
  final String id;
  final String title;
  final String message;
  final NotificationType type;
  final DateTime timestamp;
  final bool isRead;
  final String? actionRoute;
  
  const NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.timestamp,
    this.isRead = false,
    this.actionRoute,
  });
}

enum NotificationType {
  like,
  comment,
  follow,
  system,
}
```

### Onboarding Page Model
```dart
class OnboardingPageModel {
  final String title;
  final String description;
  final String imagePath;
  
  const OnboardingPageModel({
    required this.title,
    required this.description,
    required this.imagePath,
  });
}
```


## Correctness Properties

*A property is a characteristic or behavior that should hold true across all valid executions of a system-essentially, a formal statement about what the system should do. Properties serve as the bridge between human-readable specifications and machine-verifiable correctness guarantees.*

After analyzing all acceptance criteria and performing property reflection to eliminate redundancy, the following properties capture the testable behavioral requirements of the Flutter UI application:

### Property 1: Theme Toggle Round-Trip

*For any* theme state (light or dark), toggling the theme twice should return to the original theme state.

**Validates: Requirements 3.4**

### Property 2: Theme Persistence Round-Trip

*For any* theme preference (light or dark), saving the preference and then loading it should return the same theme preference.

**Validates: Requirements 3.6**

### Property 3: Deep Link Navigation

*For any* registered screen route in the application, the router should be able to navigate to that screen via its deep link path.

**Validates: Requirements 5.3**

### Property 4: Navigation History Maintenance

*For any* sequence of forward navigation actions, the back stack should contain all previously visited screens in reverse order.

**Validates: Requirements 5.4**

### Property 5: Back Navigation Returns to Previous Screen

*For any* navigation sequence where a user navigates from screen A to screen B, pressing back from screen B should return to screen A.

**Validates: Requirements 5.5, 18.7**

### Property 6: Loading State Display

*For any* screen in a loading state, the loading indicator component should be visible to the user.

**Validates: Requirements 9.1**

### Property 7: Empty State Display

*For any* screen with an empty content collection, the empty state component should be displayed instead of an empty list.

**Validates: Requirements 10.1, 17.5, 22.4, 24.4, 25.3**

### Property 8: Content Navigation

*For any* content item displayed in a list or grid (explore, search results, bookmarks), tapping that item should navigate to the content detail screen with the correct content data.

**Validates: Requirements 16.5, 17.4, 24.5, 25.4**

### Property 9: Bookmark Addition

*For any* content item, when a user bookmarks it, that content should appear in the bookmarks list.

**Validates: Requirements 18.6**

### Property 10: Notification Navigation

*For any* notification with an action route defined, tapping that notification should navigate to the specified route.

**Validates: Requirements 22.5**

### Property 11: Search Filtering Correctness

*For any* search query string, the search results should only contain content items where the title or description contains the query string (case-insensitive).

**Validates: Requirements 24.3**

### Property 12: Required Field Validation

*For any* form with required fields, submitting the form with any required field empty should display validation error messages for all empty required fields.

**Validates: Requirements 27.1**

### Property 13: Email Format Validation

*For any* string that does not match the email format pattern (contains @ and domain), the email validator should return an error message.

**Validates: Requirements 27.2**

### Property 14: Password Length Validation

*For any* string with length less than 8 characters, the password validator should return an error message indicating the minimum length requirement.

**Validates: Requirements 27.3**

### Property 15: Interactive Component Accessibility

*For any* interactive component (button, text field, card with tap handler), the widget should have a semantic label or semantics properties defined for screen reader support.

**Validates: Requirements 28.1**

### Property 16: Error Message Display

*For any* error that occurs during application execution, a user-friendly error message should be displayed to the user (not a raw exception message).

**Validates: Requirements 30.1**

### Property 17: Error Logging

*For any* error that occurs during application execution, the error details should be logged to the console or logging system.

**Validates: Requirements 30.2**

### Property 18: Recoverable Error Retry

*For any* recoverable error (validation error, simulated network error), the error UI should include a retry button or action.

**Validates: Requirements 30.3**

### Property 19: Error Resilience

*For any* handled error condition, the application should continue running without crashing (no unhandled exceptions).

**Validates: Requirements 30.4**



## Error Handling

### Error Categories

**Validation Errors**
- User input that fails validation rules (empty required fields, invalid email format, short passwords)
- Handled at the form level with inline error messages
- Non-blocking errors that allow user correction
- Error messages displayed below the relevant TextField component
- Error text styled in error color from theme (red)

**Navigation Errors**
- Attempts to navigate to non-existent routes
- Handled by GoRouter with fallback to 404 or home screen
- Logged for debugging purposes
- User shown a "Page not found" message with option to return home

**State Errors**
- Invalid state transitions (e.g., accessing user data before authentication)
- Handled with null checks and default values
- Graceful degradation to safe default state
- Logged for debugging

**Unexpected Errors**
- Unhandled exceptions during widget build or event handling
- Caught by Flutter's ErrorWidget.builder override
- Display user-friendly error screen with retry option
- Full error details logged to console
- Application continues running (no crash)

### Error Handling Strategy

**Form Validation**
```dart
class Validators {
  static String? required(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }
    return null;
  }
  
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    return null;
  }
  
  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }
    return null;
  }
}
```

**Global Error Handler**
```dart
void main() {
  // Catch Flutter framework errors
  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details);
    // Log to console or crash reporting service
    debugPrint('Flutter Error: ${details.exception}');
    debugPrint('Stack trace: ${details.stack}');
  };
  
  // Catch async errors
  PlatformDispatcher.instance.onError = (error, stack) {
    debugPrint('Async Error: $error');
    debugPrint('Stack trace: $stack');
    return true;
  };
  
  runApp(const MyApp());
}
```

**Error Widget Override**
```dart
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    ErrorWidget.builder = (FlutterErrorDetails details) {
      return ErrorState(
        title: 'Something went wrong',
        message: 'We encountered an unexpected error. Please try again.',
        onRetry: () {
          // Trigger rebuild or navigation
        },
      );
    };
    
    return MaterialApp.router(
      routerConfig: appRouter,
      // ...
    );
  }
}
```

**Provider Error Handling**
```dart
class ExploreProvider extends ChangeNotifier {
  List<ContentModel> _content = [];
  bool _isLoading = false;
  String? _error;
  
  Future<void> loadContent() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();
      
      // Simulate data loading
      await Future.delayed(const Duration(seconds: 1));
      _content = ExploreData.getContent();
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to load content. Please try again.';
      _isLoading = false;
      notifyListeners();
      
      // Log error
      debugPrint('Error loading content: $e');
    }
  }
  
  void retry() {
    loadContent();
  }
}
```

**Error State UI**
```dart
class ErrorState extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback? onRetry;
  
  const ErrorState({
    required this.title,
    required this.message,
    this.onRetry,
  });
  
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              PrimaryButton(
                text: 'Retry',
                onPressed: onRetry,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
```

### Error Recovery Strategies

**Retry Pattern**
- For transient errors (simulated network issues), provide retry button
- Retry attempts the same operation again
- Loading state shown during retry
- Success or new error state shown after retry

**Fallback Pattern**
- For missing data, use default values or empty states
- For missing images, use placeholder icons or avatars
- For missing routes, redirect to home screen

**Graceful Degradation**
- If theme preference fails to load, default to system theme
- If user data fails to load, show generic welcome message
- If content fails to load, show empty state with retry option

**User Feedback**
- All errors show user-friendly messages (no technical jargon)
- Error messages explain what went wrong in simple terms
- Error messages suggest next steps when possible
- Success messages confirm when errors are resolved

## Testing Strategy

### Overview

The testing strategy employs a dual approach combining unit tests for specific examples and edge cases with property-based tests for universal behavioral properties. This ensures both concrete correctness and comprehensive coverage across the input space.

### Testing Framework Selection

**Unit Testing**: Flutter's built-in `flutter_test` package
- Provides widget testing capabilities
- Includes matcher library for assertions
- Supports mocking with `mockito` or manual mocks
- Integrated with Flutter tooling

**Property-Based Testing**: `dart_check` package
- Dart implementation of property-based testing (similar to QuickCheck)
- Generates random test inputs automatically
- Configurable number of test iterations
- Shrinks failing cases to minimal examples

**Installation**
```yaml
dev_dependencies:
  flutter_test:
    sdk: flutter
  dart_check: ^0.5.0
  mockito: ^5.4.0
  build_runner: ^2.4.0
```

### Test Organization

```
test/
├── unit/
│   ├── validators_test.dart
│   ├── theme_test.dart
│   ├── models_test.dart
│   └── widgets/
│       ├── button_test.dart
│       ├── text_field_test.dart
│       └── card_test.dart
├── widget/
│   ├── screens/
│   │   ├── login_screen_test.dart
│   │   ├── home_screen_test.dart
│   │   └── explore_screen_test.dart
│   └── components/
│       ├── loading_indicator_test.dart
│       └── empty_state_test.dart
├── property/
│   ├── theme_properties_test.dart
│   ├── navigation_properties_test.dart
│   ├── validation_properties_test.dart
│   ├── search_properties_test.dart
│   └── error_handling_properties_test.dart
└── integration/
    ├── app_flow_test.dart
    └── navigation_flow_test.dart
```

### Unit Testing Approach

Unit tests focus on specific examples, edge cases, and component structure verification.

**Example: Validator Unit Tests**
```dart
void main() {
  group('Validators', () {
    group('required', () {
      test('returns error for null value', () {
        expect(Validators.required(null), 'This field is required');
      });
      
      test('returns error for empty string', () {
        expect(Validators.required(''), 'This field is required');
      });
      
      test('returns error for whitespace-only string', () {
        expect(Validators.required('   '), 'This field is required');
      });
      
      test('returns null for valid value', () {
        expect(Validators.required('valid'), null);
      });
    });
    
    group('email', () {
      test('returns error for invalid email format', () {
        expect(Validators.email('notanemail'), isNotNull);
        expect(Validators.email('missing@domain'), isNotNull);
        expect(Validators.email('@nodomain.com'), isNotNull);
      });
      
      test('returns null for valid email', () {
        expect(Validators.email('user@example.com'), null);
        expect(Validators.email('test.user@domain.co.uk'), null);
      });
    });
    
    group('password', () {
      test('returns error for password shorter than 8 characters', () {
        expect(Validators.password('short'), isNotNull);
        expect(Validators.password('1234567'), isNotNull);
      });
      
      test('returns null for password with 8 or more characters', () {
        expect(Validators.password('12345678'), null);
        expect(Validators.password('longerpassword'), null);
      });
    });
  });
}
```

**Example: Widget Structure Tests**
```dart
void main() {
  group('LoginScreen', () {
    testWidgets('contains email and password text fields', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: LoginScreen()),
      );
      
      expect(find.byType(AppTextField), findsNWidgets(2));
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
    });
    
    testWidgets('contains login button', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: LoginScreen()),
      );
      
      expect(find.widgetWithText(PrimaryButton, 'Login'), findsOneWidget);
    });
    
    testWidgets('contains links to signup and forgot password', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: LoginScreen()),
      );
      
      expect(find.text('Sign up'), findsOneWidget);
      expect(find.text('Forgot password?'), findsOneWidget);
    });
  });
  
  group('EmptyState', () {
    testWidgets('displays icon, title, and message', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: EmptyState(
            icon: Icons.inbox,
            title: 'No items',
            message: 'You have no items yet',
          ),
        ),
      );
      
      expect(find.byIcon(Icons.inbox), findsOneWidget);
      expect(find.text('No items'), findsOneWidget);
      expect(find.text('You have no items yet'), findsOneWidget);
    });
  });
}
```

### Property-Based Testing Approach

Property tests verify universal behavioral properties across many randomly generated inputs. Each test runs a minimum of 100 iterations.

**Example: Theme Properties**
```dart
import 'package:dart_check/dart_check.dart';

void main() {
  group('Theme Properties', () {
    // Feature: flutter-ui-application, Property 1: Theme Toggle Round-Trip
    test('toggling theme twice returns to original state', () {
      forAll(
        Arbitrary.boolean,
        (isDarkMode) {
          final provider = ThemeProvider();
          provider.setThemeMode(isDarkMode ? ThemeMode.dark : ThemeMode.light);
          
          final originalMode = provider.themeMode;
          provider.toggleTheme();
          provider.toggleTheme();
          
          expect(provider.themeMode, equals(originalMode));
        },
        maxTests: 100,
      );
    });
    
    // Feature: flutter-ui-application, Property 2: Theme Persistence Round-Trip
    test('saving and loading theme preference preserves value', () async {
      forAll(
        Arbitrary.boolean,
        (isDarkMode) async {
          final provider = ThemeProvider();
          final themeMode = isDarkMode ? ThemeMode.dark : ThemeMode.light;
          
          provider.setThemeMode(themeMode);
          await provider.saveThemePreference();
          
          final newProvider = ThemeProvider();
          await newProvider.loadThemePreference();
          
          expect(newProvider.themeMode, equals(themeMode));
        },
        maxTests: 100,
      );
    });
  });
}
```

**Example: Navigation Properties**
```dart
void main() {
  group('Navigation Properties', () {
    // Feature: flutter-ui-application, Property 5: Back Navigation Returns to Previous Screen
    test('back navigation returns to previous screen', () {
      forAll(
        Arbitrary.list(Arbitrary.fromList(RouteNames.allRoutes)),
        (routes) {
          if (routes.length < 2) return; // Need at least 2 routes
          
          final router = createTestRouter();
          
          // Navigate through all routes
          for (final route in routes) {
            router.go(route);
          }
          
          // Go back and verify we're at the previous route
          router.pop();
          expect(router.location, equals(routes[routes.length - 2]));
        },
        maxTests: 100,
      );
    });
    
    // Feature: flutter-ui-application, Property 3: Deep Link Navigation
    test('all registered routes support deep linking', () {
      forAll(
        Arbitrary.fromList(RouteNames.allRoutes),
        (route) {
          final router = createTestRouter();
          
          // Navigate via deep link
          router.go(route);
          
          // Verify we're at the correct route
          expect(router.location, equals(route));
        },
        maxTests: 100,
      );
    });
  });
}
```

**Example: Validation Properties**
```dart
void main() {
  group('Validation Properties', () {
    // Feature: flutter-ui-application, Property 13: Email Format Validation
    test('invalid email strings fail validation', () {
      forAll(
        Arbitrary.string.where((s) => !s.contains('@') || !s.contains('.')),
        (invalidEmail) {
          final result = Validators.email(invalidEmail);
          expect(result, isNotNull); // Should return error message
        },
        maxTests: 100,
      );
    });
    
    // Feature: flutter-ui-application, Property 14: Password Length Validation
    test('passwords shorter than 8 characters fail validation', () {
      forAll(
        Arbitrary.string.where((s) => s.length < 8),
        (shortPassword) {
          final result = Validators.password(shortPassword);
          expect(result, isNotNull); // Should return error message
          expect(result, contains('8 characters'));
        },
        maxTests: 100,
      );
    });
    
    // Feature: flutter-ui-application, Property 12: Required Field Validation
    test('empty or whitespace strings fail required validation', () {
      forAll(
        Arbitrary.string.where((s) => s.trim().isEmpty),
        (emptyValue) {
          final result = Validators.required(emptyValue);
          expect(result, isNotNull); // Should return error message
        },
        maxTests: 100,
      );
    });
  });
}
```

**Example: Search Properties**
```dart
void main() {
  group('Search Properties', () {
    // Feature: flutter-ui-application, Property 11: Search Filtering Correctness
    test('search results only contain items matching query', () {
      forAll(
        Arbitrary.string,
        (query) {
          final provider = SearchProvider();
          final allContent = ExploreData.getContent();
          
          provider.search(query);
          final results = provider.searchResults;
          
          // Every result should contain the query in title or description
          for (final result in results) {
            final matchesTitle = result.title.toLowerCase().contains(query.toLowerCase());
            final matchesDescription = result.description.toLowerCase().contains(query.toLowerCase());
            expect(matchesTitle || matchesDescription, isTrue);
          }
          
          // Every matching item should be in results
          final expectedResults = allContent.where((content) {
            return content.title.toLowerCase().contains(query.toLowerCase()) ||
                   content.description.toLowerCase().contains(query.toLowerCase());
          }).toList();
          
          expect(results.length, equals(expectedResults.length));
        },
        maxTests: 100,
      );
    });
  });
}
```

**Example: Error Handling Properties**
```dart
void main() {
  group('Error Handling Properties', () {
    // Feature: flutter-ui-application, Property 19: Error Resilience
    test('application handles errors without crashing', () {
      forAll(
        Arbitrary.fromList([
          () => throw Exception('Test error'),
          () => throw FormatException('Format error'),
          () => throw StateError('State error'),
        ]),
        (errorGenerator) {
          final provider = ExploreProvider();
          
          // Inject error
          provider.simulateError(errorGenerator);
          
          // Provider should be in error state, not crashed
          expect(provider.error, isNotNull);
          expect(provider.isLoading, isFalse);
          
          // Should be able to retry
          provider.retry();
          expect(() => provider.loadContent(), returnsNormally);
        },
        maxTests: 100,
      );
    });
    
    // Feature: flutter-ui-application, Property 16: Error Message Display
    test('errors display user-friendly messages', () {
      forAll(
        Arbitrary.fromList([
          Exception('Network error'),
          FormatException('Parse error'),
          StateError('Invalid state'),
        ]),
        (error) {
          final message = ErrorHandler.getUserFriendlyMessage(error);
          
          // Should not contain technical terms
          expect(message.toLowerCase(), isNot(contains('exception')));
          expect(message.toLowerCase(), isNot(contains('stack trace')));
          expect(message.toLowerCase(), isNot(contains('null')));
          
          // Should be helpful
          expect(message.length, greaterThan(10));
        },
        maxTests: 100,
      );
    });
  });
}
```

### Test Coverage Goals

**Unit Tests**
- All validator functions: 100% coverage
- All data models: 100% coverage
- All reusable widgets: 100% coverage
- Screen structure verification: All 15 screens
- Edge cases: Breakpoint boundaries, empty states, error states

**Property Tests**
- All 19 correctness properties from design document
- Minimum 100 iterations per property test
- Each property test tagged with feature name and property number

**Integration Tests**
- Complete user flows: Splash → Onboarding → Login → Home
- Navigation flows: All screen transitions
- Theme switching across screens
- Form submission flows

### Running Tests

```bash
# Run all tests
flutter test

# Run unit tests only
flutter test test/unit

# Run property tests only
flutter test test/property

# Run with coverage
flutter test --coverage

# Run specific test file
flutter test test/property/validation_properties_test.dart
```

### Continuous Integration

Tests should run automatically on:
- Every commit to feature branches
- Every pull request
- Before merging to main branch
- Nightly builds for full test suite

CI should fail if:
- Any test fails
- Code coverage drops below 80%
- Build fails on any platform (Web, Android, iOS)
- Linting errors are present

### Test Maintenance

- Update tests when requirements change
- Add new property tests for new features
- Keep test data synchronized with dummy data
- Review and update test coverage regularly
- Refactor tests to reduce duplication
- Document complex test scenarios
