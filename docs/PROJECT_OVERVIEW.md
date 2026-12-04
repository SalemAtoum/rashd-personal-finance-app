# Rashd - Project Overview

## Purpose

Rashd (رَشْد) is a proposed personal-finance and financial-awareness application for users in Jordan. Its intended value is to bring everyday budgeting, financial planning, loan awareness, educational content, and basic tax/support information into one Arabic-first mobile experience.

## User journeys represented in the current UI

1. **Sign in / registration screens:** present an entry flow and basic client-side form validation.
2. **Dashboard:** presents a sample financial snapshot, budget status, transactions, and insight cards.
3. **Add transaction:** presents a bottom sheet for amount, description and category selection.
4. **Loans:** shows example loan information and provides local loan affordability / early repayment calculations.
5. **Analysis and planning:** illustrates financial what-if scenarios and a suggested savings plan.
6. **Knowledge / government support:** lists sample public-support information and educational resources, including videos and quizzes.
7. **Tax assistant:** provides predefined answers and an illustrative tax estimate.
8. **Profile and privacy mode:** displays the current demo profile and lets the user mask selected values in the UI.

## Technical design

The application uses Flutter's widget-based UI, Riverpod providers for in-memory state, model/entity classes for domain data, and a `MockDataService` as the main sample-data source. `SharedPreferences` stores the privacy-mode boolean. The tax and loan helpers perform local calculations.

No remote service layer is present. The current project does not configure Firebase, Firestore, REST APIs, banking APIs, official government APIs, or a model-serving endpoint.

## Product positioning

The best accurate description is **a Flutter personal-finance app prototype with local demo data and sample calculations**. It should not be presented as a deployed government application, licensed financial advisor, connected banking service, or AI-powered production platform.
