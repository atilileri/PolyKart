# PolyKart Product Requirements Document

## Problem Statement
The user, a Turkish native speaker, needs a specialized tool to study for the Dutch citizenship exam. Existing general-purpose flashcard apps (like Anki or Quizlet) are too generic, start empty, lack native support for multi-language context (Turkish to Dutch with English as a disambiguating bridge), and don't elegantly handle memory mnemonics (like keyword hooks, association chains, or loci tags) as first-class citizens. Furthermore, existing apps require complex setups and syncing, whereas a purely offline, focused, and pre-populated tool would remove friction and accelerate learning.

## Solution
PolyKart is a strictly offline, multi-modal, trilingual (Turkish / Dutch / English) mobile-first Flutter application. It ships pre-populated with a core curriculum of vocabulary and facts specifically tailored to the Dutch citizenship exam. It supports multiple Study Modes (Standard Review, Active Typing, Fill-in-the-Blank, Reverse), handles deep Mnemonic Attachments directly on Cards, and manages learning progression via a Spaced Repetition System (SRS). All data, including review history, is stored entirely locally on the device using Isar database.

## User Stories

1. As a learner, I want the app to come pre-populated with a core Curriculum, so that I don't have to manually create or find flashcard decks before I start studying.
2. As a learner, I want to quickly supplement the curriculum via Bulk Import from CSV/JSON, so that I can bring in external vocab lists efficiently.
3. As a learner, I want my Bulk Imports to non-destructively merge with existing Cards (preserving Review State), so that importing duplicate lists doesn't wipe my progress.
4. As a learner, I want to see the Bridge Language (English) alongside the Source Language (Turkish), so that I can disambiguate words that share the same Turkish translation.
5. As a learner, I want to see a Disambiguation Hint when doing Active Typing, so that I know exactly which Dutch synonym the app is expecting.
6. As a learner, I want to attach various Mnemonic Attachments (Keyword Method, Association Chain, Contrast Link, Loci Tag) to a Card, so that I can recall difficult words using personalized memory hooks.
7. As a learner, I want to initiate a Session with zero configuration (defaulting to due cards across all topics), so that I can jump straight into studying.
8. As a learner, I want to filter my Session by Topic (e.g., "De vs. Het"), so that I can focus my drilling on a specific thematic area.
9. As a learner, I want my first encounter with a New Card to be an Introduction that reveals all information, so that I can study the word before being tested on it.
10. As a learner, I want Introduction cards to be re-tested within the same Session, so that I can reinforce them while they are still in short-term memory.
11. As a learner, I want to assess myself on a 4-point scale (Again, Hard, Good, Easy), so that the Spaced Repetition System can accurately schedule my next review.
12. As a learner, I want the app to auto-assess my answer in Active Typing mode (Correct=Good, Incorrect=Again), so that I can move quickly.
13. As a learner, I want to override the auto-assessment in Active Typing mode, so that I can mark an answer as "Hard" if I guessed it but struggled.
14. As a learner, I want to Suspend cards (for 1 week, 1 month, or indefinitely), so that I can remove them from my review queue without permanently deleting my historical data.
15. As a learner, I want the app to pronounce the Target Language (Dutch) using device TTS, so that I can hear the word without manually recording audio.
16. As a learner, I want to be able to record custom audio for a Card, so that I can override the TTS for words it pronounces poorly.
17. As a learner, I want the app to ask for confirmation when I edit a Card, allowing me to reset its Review State if the edit significantly changed the target knowledge.

## Implementation Decisions

- **Storage:** We will use Isar NoSQL for all local persistence. This supports the many-to-many relationship between Cards and Topics, and allows us to natively query for due cards filtered by Topic (`ADR-0001`).
- **Initial State:** The app will use an initial seed script to load the base Curriculum into the Isar database on the first launch (`ADR-0002`).
- **Data Model:**
  - `Card`: The central entity. Holds text for Source, Target, and Bridge languages, a Disambiguation Hint, embedded lists of Mnemonic Attachments and Example Sentences.
  - `Topic`: A thematic grouping. Managed via IsarLinks (many-to-many) from `Card`.
  - `ReviewState`: An embedded object on `Card` that holds SRS scheduling (interval, ease, next review date, review count). A Card has exactly one ReviewState, regardless of how many Topics it belongs to.
- **Card Phases & Deletion:** Cards move through New -> Learning -> Reviewing -> Lapsed. They can be Suspended or Buried. Cards are never hard-deleted; Suspend replaces deletion.
- **Study Modes:** The mode is purely a presentation concern. Whether a card is reviewed in Standard, Active Typing, Fill-in-the-Blank, or Reverse, it feeds the exact same underlying `ReviewState`.

## Testing Decisions

To ensure the app logic is robust and the UI behaves correctly without manual regression testing, we will use the following seams:

1. **Domain Logic Seam (Pure Dart Unit Tests):**
   - **What:** The core SRS algorithm (Self-Assessment impact on Review State) and Session state management (queueing, Introduction immediate re-testing).
   - **Why:** Bypassing Isar and UI allows for fast, deterministic tests of complex scheduling math.
2. **Persistence Seam (Local Integration Tests):**
   - **What:** Isar database interactions, particularly the many-to-many Topic querying, Bulk Import merge collision behavior, and Curriculum seeding.
   - **Why:** Verifies that IsarLinks and queries work exactly as expected against a real (in-memory/temp) database instance.
3. **UI Seam (Flutter Widget Tests):**
   - **What:** Specific UI states like the Disambiguation Hint rendering in Active Typing, or the Introduction screen showing all Card faces.
   - **Why:** Ensures the presentation layer accurately reflects the underlying domain state.

## Out of Scope

- Cloud Syncing or User Authentication (strictly offline).
- Advanced memory palace UI (Loci Tags are just text strings on the card).
- Grammar checking algorithms for Fill-in-the-Blank (exact string match or manual self-assessment only).
- Dynamic sentence generation (Example Sentences are manually crafted).

## Further Notes
- We must strictly follow the Material 3 design guidelines and ensure the UI feels "premium" (subtle noise textures, multi-layered shadows, modern typography) as requested in the core rules.
- We will use `go_router` for navigation and `ChangeNotifier` / `ValueNotifier` for state management, avoiding overly complex state libraries.
