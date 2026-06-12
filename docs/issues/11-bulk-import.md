## What to build
Create a Bulk Import service that takes a CSV file, maps columns to Card schemas, and performs a non-destructive merge (adding Topics or Mnemonics) if a Card with the same Target text already exists. Create a simple debug UI button to trigger this.

## Acceptance criteria
- [ ] Service parses CSV accurately
- [ ] Non-destructive merge logic avoids overwriting ReviewState
- [ ] UI button available to trigger file selection and import

## Blocked by
- 02-curriculum-seeding
