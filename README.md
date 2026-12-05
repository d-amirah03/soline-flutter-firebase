# Soliné — Boutique Bag Atelier Services (Flutter + Firebase)

A modern Flutter application integrated with **Firebase Authentication** and **Cloud Firestore** for managing curated boutique bag services (styling, personalization, bag spa, VIP drops, gift wrapping, and repairs) with full CRUD functionality.

## Features

- **Startup / Home Page:** Editorial signature-purple welcome screen with quick navigation to **New User Account** and **Login**.
- **New Account Page:** Registration form with email format validation, password strength & confirmation checks, Firebase Authentication account creation, and friendly success/error feedback.
- **Login Page:** Input validation, Firebase Authentication sign-in, inline error messages, and direct navigation to the Service Page.
- **Service Page (Complete CRUD + Logout):**
  - **Create:** Add new boutique services (title, description, selectable icon) saved directly to Cloud Firestore.
  - **Read:** Real-time `StreamBuilder` displaying all service items cleanly as cards.
  - **Update:** Edit existing service titles, descriptions, and icons in Firestore.
  - **Delete:** Confirmation dialog before removing a service document from Firestore.
  - **Logout:** Sign out via Firebase Auth and return to the Startup screen.

## Tech Stack

- **Framework:** Flutter (Dart)
- **Authentication:** Firebase Authentication (Email/Password)
- **Database:** Cloud Firestore (`services` collection with authenticated security rules)

## Project Structure

```text
lib/
├── main.dart
├── theme/
│   └── app_theme.dart
├── models/
│   └── service_item.dart
├── services/
│   ├── auth_service.dart
│   └── firestore_service.dart
└── pages/
    ├── home_page.dart
    ├── register_page.dart
    ├── login_page.dart
    └── service_page.dart
```

## Firestore Security Rules

```js
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /services/{serviceId} {
      allow read, write: if request.auth != null;
    }
  }
}
```
