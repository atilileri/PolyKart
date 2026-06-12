# PolyKart

A fully offline, trilingual flashcard app for studying for the Dutch citizenship exam. Teaches Dutch and English from Turkish.

## Language

**Card**:
A single unit of knowledge about a word, phrase, or concept. Holds required text in all three language roles (Source, Target, Bridge), an optional Disambiguation Hint, optional media (images, TTS pronunciations), zero or more Mnemonic Attachments, and zero or more Example Sentences. A Card exists independently of any Topic.
_Avoid_: Flashcard, entry, item

**Disambiguation Hint**:
An optional short text field on a Card used to differentiate synonyms during testing (e.g., "furniture, not the building"). Displayed alongside the Source Language prompt in Active Typing and Reverse modes to clarify exactly which Target word is expected.
_Avoid_: Clue, help text

**Example Sentence**:
A hand-crafted Dutch sentence stored on a Card, used by Fill-in-the-Blank mode. A Card can hold multiple sentences for variety. The app picks one at random during review. If a Card has no Example Sentences, Fill-in-the-Blank mode is unavailable for that Card.
_Avoid_: Context sentence, cloze, template

**Source Language**:
Turkish. The language the learner already knows. Used as the prompt in Standard Review.
_Avoid_: Native language, L1

**Target Language**:
Dutch. The language being learned. Used as the prompt in Reverse mode. The testing axis is always Source ↔ Target.
_Avoid_: Foreign language, L2

**Bridge Language**:
English. Always required on every Card, but never used as the sole prompt or sole answer. Shown alongside Source or Target for disambiguation and context.
_Avoid_: Helper language, reference language, L3

**Topic**:
A thematic lens for grouping Cards (e.g., "De vs. Het", "KNM Facts"). A Card can belong to many Topics and a Topic contains many Cards.
_Avoid_: Deck, category, tag, folder

**Review State**:
The spaced-repetition scheduling data for a Card: current interval, ease factor, next review date, and review count. Belongs to the Card itself — not scoped per Topic. A Card has exactly one Review State regardless of how many Topics it appears in.
_Avoid_: SRS data, schedule, progress

**Mnemonic Attachment**:
A memory aid attached to a Card. Each Card holds zero or more attachments as an embedded typed list. Four recognized types: Keyword Method (a phonetically similar Turkish word plus a bridging image), Association Chain (an ordered sequence of short visual scenes), Contrast Link (the target word paired with its Dutch antonym), and Loci Tag (a free-text spatial label for personal reference, e.g., "Living Room – Sofa").
_Avoid_: Mnemonic, hint, note

**Study Mode**:
A presentation variant for reviewing a Card. Four modes exist: Standard Review (see card, self-assess), Active Typing (type the Dutch word from memory), Fill-in-the-Blank (complete a missing word in a Dutch sentence), and Reverse (shown Dutch, produce Turkish). All modes feed the same Review State — mode is a display concern, not a scheduling concern.
_Avoid_: Exercise type, quiz type, game mode

**Card Phase**:
The lifecycle stage of a Card. Six phases exist: **New** (never reviewed), **Learning** (short intervals after first review, not yet graduated), **Reviewing** (normal SRS intervals in days/weeks), **Lapsed** (demoted back to short intervals after a failed recall, until re-graduated to Reviewing), **Suspended** (manually frozen for a chosen duration — excluded from all sessions until the duration expires or the learner manually reactivates from the suspended list), and **Buried** (temporarily hidden until the next day). Cards are never deleted; Suspend replaces deletion.
_Avoid_: Card status, card state

**Suspend Duration**:
The length of time a Card stays Suspended. Three options: 1 week, 1 month, or indefinite (until manually reactivated). When a timed suspension expires, the Card returns to its previous phase.
_Avoid_: Freeze period, snooze

**Session**:
A single study sitting. The app auto-selects defaults (Topic filter, Study Mode, session size) and starts immediately. All settings remain visible and adjustable mid-session. A Session includes at most 5 New cards; the rest are due review cards.
_Avoid_: Review, round, quiz

**Introduction**:
The special first encounter with a New Card. Reveals all faces of the Card (Source, Target, Bridge, pronunciation, Mnemonic Attachments) for study. After the learner advances, the Card transitions to Learning phase and is re-tested within the same Session at short intervals (minutes later) — not deferred to the next day.
_Avoid_: Teaching step, preview, onboarding

**Self-Assessment**:
The learner's rating of their recall after seeing a Card's answer. Four options: **Again** (failed recall — interval collapses, Card enters or stays in Lapsed), **Hard** (struggled — interval grows slowly), **Good** (normal effort — interval grows at standard rate), **Easy** (instant recall — interval grows aggressively). In Active Typing mode, the app auto-assesses (correct = Good, incorrect = Again) but the learner can manually adjust to any rating after seeing the result.
_Avoid_: Grading, scoring, rating

**Pronunciation**:
The spoken audio for the Target Language text. Defaults to the device's offline Text-to-Speech (TTS) engine. The learner can override this by recording custom audio directly within the app (e.g., asking a native speaker to record the word).
_Avoid_: Audio, sound, voice

**Curriculum**:
The pre-bundled set of Cards and Topics that ships with the app, covering the core citizenship exam material. The app does not start empty; it comes pre-populated with this data on first launch.
_Avoid_: Seed data, default cards, built-in cards

**Bulk Import**:
A mechanism to ingest external files (e.g., CSV or JSON) to quickly scaffold many new Cards at once. Used to supplement the Curriculum with custom vocabulary lists without manually typing each Card on a mobile keyboard. If an imported Card matches the Target Language of an existing Card, the import performs a non-destructive merge: it adds new Topics or Mnemonics to the existing Card but leaves the Review State intact.
_Avoid_: File upload, mass add
