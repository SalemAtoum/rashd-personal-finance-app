# Implementation Status and Review Notes

## Implemented in the codebase

| Area | Current state |
|---|---|
| Arabic RTL UI and Cairo fonts | Implemented |
| Dashboard layout | Implemented with mock financial figures |
| Navigation between main sections | Implemented with local widget state |
| Financial what-if simulation | Local calculation over mock summary values |
| Loan list and detail views | Static sample data and local formulas |
| Loan safety / repayment calculator | Local calculations; not connected to a lender |
| Financial plan | Generated from fixed sample rules and values |
| Educational content and quizzes | Static content; quiz points live only in app state |
| YouTube lessons | External YouTube playback when the source URL is available |
| Tax FAQ / estimate | Static FAQ and hard-coded illustrative formula |
| Government support directory | Static sample entries and external links |
| Privacy display toggle | UI masking plus local SharedPreferences value |

## Incomplete / simulated areas

- Login waits briefly and then loads the fixed demo user. Credentials are not checked against a server.
- Sign-up validates fields but does not register or persist a user.
- The add-transaction Save button dismisses the sheet without storing a transaction.
- Dashboard data, loan records, insights, education content and government support data come from `MockDataService`.
- Several profile/help/settings actions are placeholders.
- Points, completed tasks, and simulation settings are held in Riverpod state and are not persisted across sessions.
- No production API, cloud database, authentication, payment, bank feed, identity service, or AI model is configured.

## Important correctness and privacy warnings

- The original archive included a browser profile under `.dart_tool/chrome-device` with browser databases (including history, cookies and login-related stores), as well as Flutter build output and local machine configuration. These generated/local files have been removed from this clean package and are ignored going forward.
- The original mock profile included realistic-looking personal identity and phone values. The cleaned copy replaces them with clearly synthetic demo values.
- The tax FAQ and tax calculation constants are hard-coded and have not been legally verified. The tax screen must be treated as a UI demonstration until every rule, exemption, rate, threshold, penalty, and deadline is checked against current official Jordanian sources by qualified reviewers.
- The privacy display mode only hides selected values on screen; it does not encrypt data or provide a security boundary.
- The starter widget test in the source archive referenced an unrelated package and a missing `MyApp` widget. It has been replaced with a basic Rashd login-screen smoke test. Run `flutter test` locally to verify it using your installed Flutter toolchain.
- The splash screen referenced `assets/images/logo.png`, which was absent. The reference now points to the included `assets/images/Main_logo.png`.

## Recommended work before any real-user pilot

1. Define a threat model and data-minimization policy before collecting financial or national-ID data.
2. Implement secure authentication and server-side access control.
3. Add a backend database and persistence for transactions, budgets, loans, plans, and learning progress.
4. Validate financial calculations with tests and independent domain review.
5. Validate all Jordanian tax and government-support content using current official publications.
6. Add integration tests, accessibility checks, error handling, and release builds on each target platform.
