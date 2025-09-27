# StartHub: Project Context

This document provides the high-level context for the StartHub project. It serves as a single source of truth for the development team and the AI assistant (Cursor) to understand the project's vision, features, tech stack, and architecture.

## 1. Project Name
**StartHub**

## 2. Mission Statement
To be the exclusive, student-run launchpad where India's next generation of founders, builders, and innovators connect, collaborate, and create.

## 3. Core Philosophy
- **Student-First:** The core mobile app is **100% free** for students, forever. The user experience must be clean, professional, and ad-free.
- **Grassroots & Self-Sustaining:** The platform is designed to be run and moderated by students ("Campus Ambassadors"), not university administration.
- **B2B SaaS Monetization:** Revenue is generated from a separate suite of B2B web-based products for Recruiters and Investors. The students are the community, not the paying customers.

## 4. Target Audience
- **Primary Users (Free):** University/college students across India.
- **Primary Customers (Paid):**
  - Tech companies and startups (for recruiting).
  - Venture Capital firms, Angel Investors, and Accelerators (for deal flow).

## 5. Tech Stack
- **Mobile App:** **Flutter** (for iOS & Android from a single codebase).
- **Backend:** **Firebase**.
  - **Authentication:** Firebase Auth (for email/password and university email verification).
  - **Database:** Cloud Firestore (for user profiles, posts, chats, etc.).
  - **Serverless Logic:** Cloud Functions for Firebase (for backend tasks like verification, notifications).
  - **Storage:** Firebase Storage (for user profile pictures).

## 6. Core Product: The StartHub Student App (Flutter)

### Key Design Concept: The Two-Tier Feed
The central feed is a dynamic mix of two distinct post types to encourage both community discussion and serious team-building.

1.  **Discussion Post (💬):**
    * **Purpose:** Casual, Twitter-like posts for ideas, questions, and conversations.
    * **Look & Feel:** Compact and conversational.
    * **Features:** Standard text, hashtags, and a familiar action bar: Reply (💬), Amplify (🚀 - our version of Retweet), Like (💡 - "Good Idea!"), and Bookmark (🔖).

2.  **Opportunity Post (✨):**
    * **Purpose:** Structured, high-value posts for finding co-founders, hiring, seeking collaborators, etc.
    * **Look & Feel:** Visually distinct. It must stand out from Discussion posts with a prominent colored header banner, a subtle background tint/border, and structured fields.
    * **Features:** Does NOT use the standard action bar. Instead, it features a single, clear Call-to-Action button (e.g., "Connect", "Apply").

### Feature Modules & User Flows:

#### `auth_module`
- User signs up using their official university email (`.ac.in`, `.edu.in`).
- A unique `@handle` is generated upon sign-up.
- **Critical Flow:** The backend performs domain whitelisting and sends a verification link to activate the account.
- "Add My University" flow for unrecognized domains.
- Standard login/logout and password reset.

#### `profile_module`
- Create, view, and edit user profiles.
- Fields: Name, `@handle`, University, Graduation Year, Major, Bio, Skills (tag-based), "My Venture" (startup idea description), links (LinkedIn, GitHub).

#### `hub_feed_module`
- The main screen, showing a blended feed of Discussion and Opportunity posts from the user's university.
- **Critical Feature: Filter Chips:** The primary navigation will be `[ For You ]`, `[ Opportunities ✨ ]`, `[ Discussions 💬 ]`. Tapping `Opportunities ✨` hides all Discussion posts, and vice-versa.
- A search function to find posts or users.

#### `post_creation_module`
- Triggered by a Floating Action Button (FAB).
- Presents the user with a choice: "Create a Discussion" or "Post an Opportunity".
- The UI for creation will differ based on the choice. Opportunity creation will be a structured form (Category, Title, Skills, Description), while Discussion will be a simple text box.

#### `messaging_module`
- Real-time 1-to-1 chat between users, initiated from profiles or Opportunity posts.

#### `governance_module`
- Special permissions for "Campus Ambassadors" to moderate flagged content within their university's hub.

## 7. Key Architectural Decisions (Flutter)
- **State Management:** **Riverpod**. It's modern, scalable, and simplifies state management across the app.
- **Navigation:** **`go_router`**. For declarative navigation, handling authentication state, and potential deep linking.
- **Directory Structure:** A feature-first directory structure. Each feature will be a self-contained module.
- **Backend Integration:** Use the official FlutterFire SDKs. All Firebase interactions must be abstracted away from the UI layer through a **Repository Pattern**. For example, `PostRepository`, `AuthRepository`.