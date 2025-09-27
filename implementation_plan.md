# StartHub Implementation Plan

## Project Structure Overview

Based on Context.md requirements, here's the complete Flutter project structure:

```
start_hub/
├── lib/
│   ├── core/
│   │   ├── config/
│   │   │   └── firebase_config.dart
│   │   ├── constants/
│   │   │   └── app_constants.dart
│   │   ├── theme/
│   │   │   └── app_theme.dart
│   │   └── utils/
│   │       └── extensions.dart
│   ├── data/
│   │   ├── repositories/
│   │   │   ├── auth_repository.dart
│   │   │   ├── post_repository.dart
│   │   │   ├── profile_repository.dart
│   │   │   └── messaging_repository.dart
│   │   └── sources/
│   │       ├── firebase_auth_source.dart
│   │       ├── firestore_source.dart
│   │       └── firebase_storage_source.dart
│   ├── domain/
│   │   ├── models/
│   │   │   ├── user_model.dart
│   │   │   ├── post_model.dart
│   │   │   └── message_model.dart
│   │   └── repositories/
│   │       ├── i_auth_repository.dart
│   │       ├── i_post_repository.dart
│   │       └── i_profile_repository.dart
│   ├── features/
│   │   ├── auth/
│   │   │   ├── data/
│   │   │   │   └── auth_repository_impl.dart
│   │   │   ├── domain/
│   │   │   │   └── usecases/
│   │   │   │       ├── signup_usecase.dart
│   │   │   │       └── login_usecase.dart
│   │   │   ├── presentation/
│   │   │   │   ├── pages/
│   │   │   │   │   ├── login_page.dart
│   │   │   │   │   └── signup_page.dart
│   │   │   │   ├── providers/
│   │   │   │   │   └── auth_provider.dart
│   │   │   │   └── widgets/
│   │   │   │       └── email_input_field.dart
│   │   │   └── domain/
│   │   │       └── repositories/
│   │   │           └── i_auth_repository.dart
│   │   ├── profile/
│   │   │   ├── data/
│   │   │   │   └── profile_repository_impl.dart
│   │   │   ├── presentation/
│   │   │   │   ├── pages/
│   │   │   │   │   └── profile_page.dart
│   │   │   │   └── widgets/
│   │   │   │       └── profile_form.dart
│   │   │   └── domain/
│   │   │       └── repositories/
│   │   │           └── i_profile_repository.dart
│   │   ├── hub_feed/
│   │   │   ├── data/
│   │   │   │   └── post_repository_impl.dart
│   │   │   ├── presentation/
│   │   │   │   ├── pages/
│   │   │   │   │   └── hub_feed_page.dart
│   │   │   │   ├── providers/
│   │   │   │   │   └── feed_provider.dart
│   │   │   │   └── widgets/
│   │   │   │       ├── discussion_post_card.dart
│   │   │   │       ├── opportunity_post_card.dart
│   │   │   │       └── filter_chips.dart
│   │   │   └── domain/
│   │   │       └── repositories/
│   │   │           └── i_post_repository.dart
│   │   ├── post_creation/
│   │   │   ├── presentation/
│   │   │   │   ├── pages/
│   │   │   │   │   └── post_creation_page.dart
│   │   │   │   └── widgets/
│   │   │   │       ├── discussion_creation_form.dart
│   │   │   │       └── opportunity_creation_form.dart
│   │   │   └── domain/
│   │   │       └── usecases/
│   │   │           └── create_post_usecase.dart
│   │   ├── messaging/
│   │   │   ├── presentation/
│   │   │   │   ├── pages/
│   │   │   │   │   └── chat_page.dart
│   │   │   │   └── widgets/
│   │   │   │       └── message_bubble.dart
│   │   │   └── domain/
│   │   │       └── repositories/
│   │   │           └── i_messaging_repository.dart
│   │   └── governance/
│   │       ├── presentation/
│   │       │   ├── pages/
│   │       │   │   └── governance_page.dart
│   │       │   └── widgets/
│   │       │       └── moderation_panel.dart
│   │       └── domain/
│   │           └── repositories/
│   │               └── i_governance_repository.dart
│   ├── main.dart
│   └── router.dart
├── assets/
│   └── images/
├── test/
└── pubspec.yaml
```

## Key Dependencies Required

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.2
  
  # State Management
  flutter_riverpod: ^2.4.9
  
  # Navigation
  go_router: ^12.1.3
  
  # Firebase
  firebase_core: ^2.24.2
  firebase_auth: ^4.17.0
  cloud_firestore: ^4.15.0
  firebase_storage: ^11.2.6
  
  # UI & Utilities
  flutter_screenutil: ^5.9.0
  intl: ^0.18.1
  flutter_svg: ^2.0.9
  
  # Networking
  dio: ^5.4.0+1
  
  # Validation
  formz: ^0.6.1
  flutter_form_builder: ^9.1.0
```

## Firebase Configuration Steps

1. Create Firebase project at console.firebase.google.com
2. Add Android and iOS apps
3. Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
4. Enable required services:
   - Authentication
   - Firestore Database
   - Cloud Storage
   - Cloud Functions

## Core Implementation Sequence

### Phase 1: Foundation
1. Initialize Flutter project
2. Set up Firebase integration
3. Configure Riverpod state management
4. Create basic routing structure

### Phase 2: Authentication Module
1. Implement university email validation
2. Create signup/login flows
3. Add Firebase Auth integration
4. Implement handle generation

### Phase 3: Profile Module
1. Create user profile model
2. Build profile creation/edit UI
3. Implement profile repository
4. Add profile validation

### Phase 4: Feed Module
1. Create post models (Discussion & Opportunity)
2. Build feed UI with filter chips
3. Implement post repository
4. Add real-time updates

### Phase 5: Advanced Features
1. Messaging module
2. Post creation flows
3. Governance features
4. Testing and optimization

## Key Design Patterns

1. **Repository Pattern**: All Firebase interactions abstracted behind repository interfaces
2. **Clean Architecture**: Separation of concerns across domain/data/presentation layers
3. **Feature-First**: Each feature is self-contained in its own module
4. **State Management**: Riverpod for reactive state handling
5. **Navigation**: Declarative routing with go_router

## Critical Implementation Notes

1. **University Email Validation**: Must verify `.ac.in` and `.edu.in` domains
2. **Two-Tier Feed**: Discussion posts use standard action bar, Opportunity posts use CTA button
3. **Campus Ambassador System**: Special moderation permissions required
4. **B2B Separation**: Student app remains free, B2B features separate
5. **Repository Pattern**: All Firebase calls must go through repository abstractions