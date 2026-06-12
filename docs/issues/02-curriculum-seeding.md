## What to build
Write the startup routine that reads a bundled JSON asset containing the core citizenship exam curriculum and inserts it into the Isar database on first launch.

## Acceptance criteria
- [ ] JSON asset bundled in the app
- [ ] Startup logic checks if the DB is empty
- [ ] Curriculum parsed and inserted into `Card` and `Topic` collections
- [ ] Integration test verifies data is populated

## Blocked by
- 01-schema-and-init
