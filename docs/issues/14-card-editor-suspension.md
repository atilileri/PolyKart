## What to build
Add a "Suspend" action menu to the Card Editor. Allows the user to select 1 week, 1 month, or Indefinite. This updates the Card Phase in Isar. Ensure the Session Queue Engine respects this state and does not queue suspended cards.

## Acceptance criteria
- [ ] Suspend UI action available in editor
- [ ] Updates Card Phase to Suspended with an expiry timestamp
- [ ] Session Engine ignores suspended cards

## Blocked by
- 12-card-editor-text
