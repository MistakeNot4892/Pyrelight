## Code
- Absolute pathing/no relative pathing
- Root definitions (sets abstract_type) go in a .dm file prefixed with `_` (ie. `_foo.dm`)
- `length(foo)` not `foo.len`
- No use of `:`, use `.` so compile time checks happen.

## Style
- Default to BYOND reference style.
  - Macros: UPPERCASE()
  - Global procs: snake_case()
  - Member procs: TitleCase()
  - Member vars: snake_case
  - Constants: UPPERCASE
- Avoid single-letter vars.
- Prefix parameters with `_` ie. `datum/_client`
