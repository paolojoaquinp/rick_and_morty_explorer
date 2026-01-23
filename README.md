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

## ⚖️ Assumptions & Tradeoffs

### Assumptions

| Area | Assumption |
|------|------------|
| **API** | Rick and Morty API is available and responds in ~1-2s |
| **Connectivity** | User has internet connection (no offline mode but images are cached) |
| **Pagination** | Backend handles pagination; client requests next page |

### Tradeoffs

| Decision | Benefit | Sacrifice |
|----------|---------|-----------|
| **Debounce (1s) + restartable()** | Cancels stale requests, reduces API calls | Slight delay + extra dependency |
| **No local persistence** | Always fresh data | No offline experience |
| **Hero + flightShuttleBuilder** | Smooth card-to-avatar morphing | More animation code |
| **BLoC per feature** | Clear separation of concerns | More boilerplate |

### Error Handling

Differentiated messages: timeout, no connection, server error (500+).

---

## 📦 Key Dependencies

`flutter_bloc` · `bloc_concurrency` · `dio` · `oxidized` · `cached_network_image` · `appinio_swiper`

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
