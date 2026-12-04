# Rashd (رَشْد) - Personal Finance Management App

<div align="center">
  <img src="assets/images/Main_logo.png" alt="Rashd logo" width="210" />
  <p><strong>Smart financial awareness and personal money management for Jordanian users.</strong></p>
</div>

Rashd is an Arabic-first Flutter application concept designed to help users understand their personal finances, monitor spending, explore loan obligations, plan savings, learn basic financial skills, and view guidance related to taxes and government support programs.

> **Project status:** Academic/team prototype. The current codebase is primarily a Flutter front end powered by local mock data and client-side calculations. It is not connected to a production backend, bank, government database, identity provider, or verified tax service. Do not enter real financial or identity information.

## Main capabilities in the prototype

- **Personal finance dashboard:** sample monthly income, spending, balance, budget, transactions, and financial insights.
- **Financial simulation:** adjust illustrative income and expense assumptions and see the sample summary update locally.
- **Loan tools:** view sample loans, test affordability/safety calculations, and explore the effect of additional repayments.
- **Financial planning:** view a sample multi-month plan, suggested tasks, and savings tips.
- **Financial education:** browse static learning content, open embedded YouTube lessons, complete quizzes, and earn in-session points.
- **Tax assistant:** display predefined FAQ answers and calculate an illustrative estimate using a hard-coded formula.
- **Government support directory:** display sample support-program information and open selected external websites.
- **Privacy display mode:** mask selected values in the interface; the preference is stored locally with `shared_preferences`.
- **Arabic RTL interface:** Cairo font, Arabic localization, and right-to-left layouts.

## Technology stack

- Flutter and Dart
- Material 3
- Riverpod for client-side state management
- SharedPreferences for the local privacy-mode preference
- `fl_chart` and `percent_indicator` for visual summaries
- `youtube_player_flutter` for educational video playback
- Cairo font assets and local image assets

## Architecture at a glance

```text
lib/
├── core/          # colors, typography, theme, routing, local tax helper
├── data/          # local mock data and simple data models
├── domain/        # user, transaction, loan, plan and summary entities
└── presentation/  # providers, screens and reusable widgets

assets/
├── fonts/         # Cairo family
└── images/        # Rashd logos

android/ ios/ web/ windows/ macos/ linux/  # Flutter platform runners
```

## Run locally

Install the Flutter SDK and a supported Dart SDK, then from the repository root run:

```bash
flutter pub get
flutter run
```

To run the included widget smoke test:

```bash
flutter test
```

The project includes platform scaffolding for the listed Flutter targets. Plugin compatibility and full builds should be verified on each target before release.

## Important implementation limitations

The following items are **not implemented as production services** in this repository:

1. **Authentication and registration:** login is simulated with a delay and a fixed demo user. Registration validates some form fields but does not create an account.
2. **Backend and database:** there is no Firebase/Firestore, REST API, server, or remote persistence. Financial summaries, transactions, loans, and support content are supplied by `MockDataService`.
3. **Transaction creation:** the current add-transaction sheet closes after tapping Save; it does not persist the entered transaction.
4. **AI features:** insights and alerts are predefined or rule-based examples. No trained AI model or hosted AI service is connected.
5. **Tax guidance:** the tax engine and FAQ contain hard-coded assumptions. They have not been validated here against current Jordanian legislation or official tax guidance and must not be relied on for filing or financial decisions.
6. **Privacy mode:** it masks selected UI values; it is not encryption, access control, or a substitute for secure storage.
7. **Financial and government integrations:** no bank connections, credit bureau, identity verification, official government data exchange, or payment processing is configured.

## Recommended next steps

- Replace demo authentication with a secure identity provider and implement server-side authorization.
- Design a backend and database for users, budgets, transactions, loans, and learning progress.
- Persist transactions and user-entered data securely; avoid storing national IDs unless strictly necessary.
- Have all tax rules and government-support eligibility criteria reviewed against authoritative Jordanian sources by qualified domain experts.
- Separate financial calculation logic into tested services and add unit/widget/integration tests.
- Add privacy threat modelling, data minimization, encryption, retention controls, and clear consent flows before handling real user data.

## Data and demo safety

The app uses synthetic sample financial data. The mock identity in this cleaned repository has been replaced with generic demo values. Never commit real national IDs, phone numbers, passwords, API keys, banking data, or user transactions.

## License

No open-source license is currently assigned. Contact the project owners and confirm third-party asset/dependency terms before redistribution or public release.
