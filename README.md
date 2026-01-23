# Rick and Morty Explorer 🛸

A Flutter app that explores characters from the Rick and Morty universe using the [Rick and Morty API](https://rickandmortyapi.com/).

## 📱 How to Run the App

```bash
# Clone the repository
git clone https://github.com/paolojoaquinp/rick_and_morty_explorer.git
cd rick_and_morty_explorer

# Install dependencies
flutter pub get

# Run the app
flutter run

# Run tests
flutter test
```

**Requirements:**
- Flutter SDK ^3.9.2
- Dart SDK ^3.9.2

---

## 🏗️ Code Structure

```
lib/src/
├── core/                    # Shared utilities & design system
│   ├── design/             # Tokens (palette, typography, spacing)
│   └── utils/              # Constants, extensions, helpers
│
└── features/               # Feature-based architecture
    ├── home_screen/        # Main swiper with characters
    │   ├── data/          # Repository implementations
    │   ├── domain/        # Repository interfaces
    │   └── presentation/  # BLoC, pages, widgets
    │
    ├── search/            # Search with filters
    │   ├── data/          # SearchRepositoryImpl
    │   ├── domain/        # SearchRepository interface
    │   └── presentation/  # SearchBloc, SearchScreen
    │
    ├── detail_character/  # Character detail screen
    │
    └── shared/            # Shared models & AppShell
        ├── app_shell/     # Bottom navigation container
        └── data/models/   # CharacterModel, ResponseModel
```

**Architecture:** Clean Architecture with BLoC pattern
- **Data Layer:** Repository implementations, API calls with Dio
- **Domain Layer:** Repository interfaces (abstractions)
- **Presentation Layer:** BLoC (state management), UI widgets

---

## 🚫 Request Cancellation Implementation

Request cancellation is implemented using **two complementary strategies**:

### 1. Debounce at UI Level
```dart
// lib/src/features/search/presentation/page/widgets/rick_and_morty_search_text_field.dart
final Debouncer _debouncer = Debouncer(milliseconds: 1000);
```
Delays API calls by 1 second, preventing excessive requests while user types.

### 2. Restartable Transformer at BLoC Level
```dart
// lib/src/features/search/presentation/bloc/search_bloc.dart
on<SearchCharactersEvent>(
  _onSearchCharacters,
  transformer: restartable(),  // from bloc_concurrency
);
```
**Effect:** When a new `SearchCharactersEvent` is dispatched, any in-flight request is automatically cancelled. Only the latest request completes.

**Flow:**
```
User types "R" → [debounce 1s] → User types "Ri" → [debounce 1s] → User types "Rick"
                                                                        ↓
                                                            Only "Rick" triggers API call
                                                            If user types again, previous call is cancelled
```

---

## ⚖️ Assumptions & Tradeoffs

### Assumptions

| Area | Assumption |
|------|------------|
| **API** | Rick and Morty API is available and responds in ~1-2s |
| **Connectivity** | User has internet connection (no offline mode) |
| **Pagination** | Backend handles pagination; client requests next page |
| **Filters** | Status/gender values are fixed (alive/dead/unknown, male/female/genderless/unknown) |

### Tradeoffs

| Decision | Benefit | Sacrifice |
|----------|---------|-----------|
| **No local persistence** | Always fresh data from API | No offline experience |
| **Hero animation with flightShuttleBuilder** | Smooth card-to-avatar morphing | Slightly more complex animation code |
| **BLoC per feature** | Clear separation of concerns | More boilerplate than single state |
| **restartable() transformer** | Cancels stale requests automatically | Requires bloc_concurrency dependency |
| **1s debounce** | Reduces API calls significantly | Slight delay before results appear |

### Error Handling

Differentiated error messages for better UX:
- `Connection timeout. Please try again.`
- `No internet connection. Check your network.`
- `Server error (500). Try again later.`

---

## 📦 Key Dependencies

| Package | Purpose |
|---------|---------|
| `flutter_bloc` | State management |
| `bloc_concurrency` | Restartable transformer for request cancellation |
| `dio` | HTTP client |
| `oxidized` | Result type (Ok/Err) |
| `cached_network_image` | Image caching |
| `appinio_swiper` | Card swiper UI |

---

## 🧪 Testing

```bash
# Run all tests
flutter test

# Run search feature tests only
flutter test test/lib/features/search/
```

Test coverage includes:
- BLoC state transitions (success, error, empty)
- Filter combinations
- Stress tests (large datasets, rapid typing, unicode)

---

@paolojoaquinp

## 📄 License

MIT License
