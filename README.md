# HomeServe Uzbekistan

A cross-platform Flutter application for local household services and service-provider management in Uzbekistan (Tashkent districts). Household customers can browse local service categories (`Elektrik`, `Santexnik`, `Texnika Ta'miri`, `Dezinfeksiya`, `Qulf Ochish`, `Care`, `Remont`, `Bog'bonlik`), get AI-assisted problem diagnosis and fair UZS price estimates, check live CBU.uz exchange rates and Tashkent weather advisories, submit requests, and chat directly with masters. Solo masters and multi-service companies get a dedicated business workspace to toggle availability, filter orders, chat with clients, and track total profit.

## How to Run

1. Ensure Flutter 3.x (`flutter --version`) and Dart 3.x are installed.
2. Fetch dependencies:
   ```bash
   flutter pub get
   ```
3. (Optional) Pass a Gemini API key at build/run time, or enter it inside **Settings** in the app:
   ```bash
   flutter run --dart-define=GEMINI_API_KEY=YOUR_KEY
   ```
4. Run static analysis and tests:
   ```bash
   flutter analyze
   flutter test
   ```

## Tech Stack
- **Framework**: Flutter 3.x, Dart 3.x
- **State Management**: `flutter_riverpod` 3.x (`Notifier`, `AsyncNotifier`, `FutureProvider`)
- **Navigation**: `go_router` (36 distinct screens, parameterized routes with arguments)
- **Persistence**: `sqflite` (orders, providers, chat messages, reviews, notifications) + `shared_preferences` (user session, dark mode, favorites, Gemini API key)
- **REST APIs**: Central Bank of Uzbekistan (`cbu.uz`) exchange rates & Open-Meteo Tashkent weather forecast
- **AI Model**: Google Gemini Cloud AI (`gemini-2.5-flash`) with deterministic offline fallback

---

## Team Workload & Weekly Commit Plan (Team Flutter101)

| Member | Role | Week 12 (Mon 30 Nov – Sun 6 Dec) | Week 13 (Mon 7 Dec – Sun 13 Dec) |
| --- | --- | --- | --- |
| **Member 1** | Database, Persistence & REST API | Core models (`lib/models/app_user.dart`, `service_provider.dart`, `service_order.dart`, `external_data.dart`, `lib/models/README.md`), `lib/data/seed_data.dart`, `lib/ui/widgets/async_state_view.dart` | `lib/data/local_database_service.dart`, `lib/data/preferences_service.dart`, `lib/data/rest_api_service.dart`, `lib/data/README.md`, `lib/state/service_providers.dart`, `test/services_test.dart`, `test/README.md` |
| **Member 2** | Auth, Theme & Customer Flow | `lib/models/service_category.dart`, `lib/ui/theme/app_theme.dart`, `lib/ui/theme/README.md`, `lib/ui/widgets/provider_card.dart`, `lib/ui/screens/auth_screens.dart` | `lib/ui/screens/customer_screens.dart`, `test/widget_test.dart` |
| **Member 3** | Orders, Chat & Gemini AI | `lib/models/chat_message.dart`, `lib/models/review.dart`, `lib/ui/widgets/order_card.dart`, `lib/ui/widgets/status_badge.dart`, `lib/ui/screens/order_and_ai_screens.dart` | `lib/data/gemini_ai_service.dart`, `test/models_test.dart` |
| **Member 4** | Business Workspace, Routing & State | `lib/models/notification_item.dart`, `lib/routing/app_router.dart`, `lib/routing/README.md`, `lib/ui/widgets/app_shell.dart`, `lib/ui/widgets/README.md`, `lib/ui/README.md`, `lib/ui/screens/business_screens.dart`, `lib/ui/screens/README.md` | `lib/state/app_state_providers.dart`, `lib/state/README.md`, `lib/ui/screens/profile_and_utility_screens.dart`, `lib/main.dart`, `lib/README.md` |

### Weekly Commit Guidelines
- **Week 12 (Models, Screens & Navigation)**: Each member commits their Week 12 files on their own branch (e.g. `member1-week12`) in 2+ meaningful commits and merges into `main` using **Create a merge commit**.
- **Week 13 (State Management, Data & Tests)**: Each member commits their Week 13 files on their own branch (e.g. `member1-week13`) and merges into `main`.
- **Week 14 (Mon 14 Dec – Sun 20 Dec)**: Final persistence checks, bug fixes, and test polish before the **Mon 21 Dec, 08:00 (UTC+5)** deadline.
