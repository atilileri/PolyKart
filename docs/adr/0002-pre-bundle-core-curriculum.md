# Pre-bundle the Core Curriculum

PolyKart will ship with a pre-populated database containing the core citizenship exam curriculum (Cards and Topics), rather than starting as an empty vessel.

Most flashcard apps (like Anki) start completely empty and require the user to find and download decks. Because PolyKart is purpose-built for a specific exam (the Dutch citizenship exam for Turkish speakers), requiring the user to manually build or import the baseline curriculum creates unnecessary friction. On first launch, the app will execute a seeding routine (e.g., parsing bundled JSON assets into Isar) to establish the core Curriculum. The user can then supplement this baseline via inline creation or Bulk Import.
