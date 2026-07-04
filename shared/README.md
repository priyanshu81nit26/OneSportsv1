# shared/

Cross-cutting TypeScript contracts consumed by both `functions/` and
`web_admin/`/`web_viewer/` — docs/08-folder-structure.md §1.

Empty in Phase 0. Domain-specific request/response types currently live in
each domain's own `contracts.ts` (e.g. `functions/src/payments/contracts.ts`).
Promote a type here only when a second package (a web app) needs to import
it too — don't pre-abstract before that need exists.
