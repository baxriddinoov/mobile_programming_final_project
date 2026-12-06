# Member 1 — Database, Persistence & REST API

## Role
Database (`sqflite`), local preferences (`shared_preferences`), seed data, core data models, REST API client (`cbu.uz` & Open-Meteo), and async UI state handling.

## Week 12 (Commit by Sunday, 6 Dec 2026, 23:59)
Copy the contents of `week12/` into the repository root, then commit and push under your own GitHub account:
- `lib/models/app_user.dart`
- `lib/models/service_provider.dart`
- `lib/models/service_order.dart`
- `lib/models/external_data.dart`
- `lib/models/README.md`
- `lib/data/seed_data.dart`
- `lib/ui/widgets/async_state_view.dart`

Suggested commit messages:
1. `Add core user, provider, order, and external API data models`
2. `Add Tashkent seed data and AsyncStateView loading/retry widget`

## Week 13 (Commit during Mon 7 Dec – Sun 13 Dec 2026)
Copy the contents of `week13/` into the repository root, then commit and push under your own GitHub account:
- `lib/data/local_database_service.dart`
- `lib/data/preferences_service.dart`
- `lib/data/rest_api_service.dart`
- `lib/data/README.md`
- `lib/state/service_providers.dart`
- `test/services_test.dart`
- `test/README.md`

Suggested commit messages:
1. `Implement SQLite database and SharedPreferences persistence services`
2. `Add CBU.uz & Open-Meteo REST API client, Riverpod service providers, and unit tests`
