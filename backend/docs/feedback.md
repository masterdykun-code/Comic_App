# Ratings and Comments

This module reuses the existing Rating and Comment models and the shared Prisma
Client. Ratings are now submitted as rated root comments; legacy Rating rows
remain readable for compatibility. The `comment_scores` migration adds
`comments.score` with a `1..5` CHECK constraint (nullable for legacy comments).
All mutations in automated unit/HTTP tests use isolated memory/mock stores; the
real `webnovel_db` is not seeded, modified or reset.

## API

| Method | Path | Access / behavior |
| --- | --- | --- |
| GET | `/api/stories/:storyId/ratings` | Public, PUBLISHED Story only |
| PUT | `/api/stories/:storyId/my-rating` | Authenticated; always 403 `USE_RATED_COMMENTS` |
| DELETE | `/api/stories/:storyId/my-rating` | Authenticated; always 403 `FEEDBACK_IMMUTABLE` |
| GET | `/api/stories/:storyId/comments` | Public visible root threads |
| POST | `/api/stories/:storyId/comments` | Authenticated, PUBLISHED Story only |
| GET | `/api/comments/:id/replies` | Public visible root's replies, paginated |
| PATCH | `/api/comments/:id` | Authenticated; always 403 `FEEDBACK_IMMUTABLE` |
| DELETE | `/api/comments/:id` | Authenticated; always 403 `FEEDBACK_IMMUTABLE` |
| PATCH | `/api/admin/comments/:id/moderate` | Active ADMIN only |
| GET | `/api/admin/comments` | Active ADMIN only |

All list APIs accept `page` (default 1), `limit` (default 20, maximum 100), and
`sort=newest|oldest` where noted. Defaults are newest for ratings/root comments
and oldest for replies. Sorting uses creation time and UUID as a stable tie
breaker.

List responses use `{ success, message, data, pagination }`. Pagination includes
`page`, `limit`, `total`, `totalPages`. All responses have `Cache-Control: no-store`
to avoid retaining content after moderation. Unknown body/query fields, repeated
query keys, invalid UUIDs, numeric overflow and invalid sort values return 400.
Guests may read public data; all mutations require the existing Bearer Access
Token middleware. Client-supplied userId, role/status reassignment and foreign
Story IDs in request bodies are rejected by strict Zod schemas.

## Ratings and scores

Root comments require an integer `score` from 1 to 5. `GET
/api/stories/:storyId/ratings` returns legacy Rating rows in `data` while
`summary` combines legacy ratings with visible root comments that have a score:

```json
{
  "averageScore": 3.33,
  "totalRatings": 3,
  "distribution": { "1": 1, "2": 0, "3": 0, "4": 1, "5": 1 }
}
```

The average is rounded to two decimal places. For no ratings it is null, with
zero totals and all five star buckets present. Hidden roots and replies, and
replies without a score, never affect the summary. Summary and page rows share
one RepeatableRead transaction snapshot. Legacy ratings include only record
metadata and `user: { username, displayName, avatarUrl }`; no account IDs,
email, role, hashes or tokens are exposed. Draft/missing Stories return 404 for
public reads and writes.

The legacy mutation endpoints are kept for older clients but are immutable:
`PUT /api/stories/:storyId/my-rating` always returns 403 `USE_RATED_COMMENTS`
telling the client to submit a rated comment instead, and `DELETE
/api/stories/:storyId/my-rating` always returns 403 `FEEDBACK_IMMUTABLE`.

## Comments and replies

POST body: `{ "score": 4, "content": "Good story", "parentId": null }`.
Root comments must include `score`; replies may target a visible root comment
and their `score` is ignored (replies never change the story rating). PATCH body
is validated as `{ "content": "Updated text" }` but the endpoint is disabled.
Text is trimmed, nonblank and limited to 3000 UTF-16 code units. Control
characters, invisible-only input and angle brackets/HTML are rejected.
Newlines/tabs remain plain text. The API stores plain text; clients must render
it as text instead of interpreting it as HTML. Validation does not attempt
arbitrary HTML rewriting or sanitization.

A reply must reference a VISIBLE root belonging to the same Story. Replying to a
reply returns 400 `REPLY_DEPTH_EXCEEDED`; missing, hidden or cross-story parents
return 404. Existing composite parent/story foreign keys remain unchanged.

GET comments paginates **roots**, including up to 20 visible replies per root
(oldest first) and `repliesPagination` with the visible reply total. Use
GET `/api/comments/:rootId/replies?page=2&limit=20` for the rest. The extra endpoint
prevents silently truncating large discussions while bounding each response.
At most 100 roots and 20 replies/root are included in a root-list request.
Hidden replies never contribute to public reply counts. Hidden roots suppress
the entire thread, including visible children and the direct replies endpoint.
Draft Story threads likewise return 404. No recursion or grandchildren are
included in public responses. Public comment objects include `id`, `storyId`,
`parentId`, `content`, `score` (null for legacy/reply rows), timestamps and
`user: { username, displayName, avatarUrl }`.

## Immutability, deletion and moderation

Submitted comments cannot be edited or deleted by any caller, including their
owner or an ADMIN. `PATCH /api/comments/:id` and `DELETE /api/comments/:id`
return 403 `FEEDBACK_IMMUTABLE` after authentication and request validation.
This preserves discussion threads and rating history. Moderation is the only
supported way to remove content from public view.

Moderation body: `{ "status": "VISIBLE" }` or `{ "status": "HIDDEN" }`. Both
middleware authorization and a transaction-time active ADMIN check are enforced.
Moderation works on published and unpublished Stories. The response confirms
only id, storyId, status and updatedAt, without returning hidden content. Hiding
a root does not rewrite its children's statuses. Restoring a root restores
visibility of children that are themselves VISIBLE; hidden children stay hidden.
Restoring a child under a hidden root does not expose it publicly.

POST comments is rate limited to 10 attempts/minute per authenticated account
plus 60 attempts/minute per IP; failed attempts also count. Token refresh does
not reset the account key. Limits use the existing express-rate-limit MemoryStore,
so they are per process and reset on restart; multiple application processes
would need a shared rate-limit store for a global quota. Public reads and ADMIN
moderation use separate limits.

## Concurrency and operational limits

Writes use a PostgreSQL transaction-scoped advisory lock per Story, with a
separate namespace from reading/bootstrap locks. ReadCommitted ensures a fresh
view after acquiring a waiting lock. Story row locks use FOR SHARE, matching the
existing parent-before-child writer order and protecting publication checks.
Comment creation and moderation are serialized within a Story. Comment identity
is resolved read-only, then the record is re-read inside the write transaction.

Lock wait is bounded to 5 seconds and the transaction to 10 seconds. P2034 retries
up to three attempts; uniqueness/FK/lock conflicts return sanitized 409; missing
records return 404. Unexpected errors use the existing safe HTTP 500 handler.
All transactions roll back on exceptions.

The lock protocol is cooperative; future direct SQL writers must preserve it.
A particularly hot Story can contend because its feedback writes serialize.
No moderation audit log or recoverable deletion exists in the current schema;
this implementation does not claim otherwise. Rating review moderation, comment
likes and multi-criteria scores are outside this scope.

## Files

- `src/types/feedback.types.ts`
- `src/middlewares/feedback.validation.ts`
- `src/middlewares/comment.rate-limit.ts`
- `src/services/feedback.store.ts`
- `src/services/feedback.service.ts`
- `src/services/rating.service.ts`
- `src/services/comment.service.ts`
- `src/controllers/rating.controller.ts`
- `src/controllers/comment.controller.ts`
- `src/routes/rating.routes.ts`
- `src/routes/comment.routes.ts`
- `prisma/migrations/20261107000000_comment_scores/migration.sql`
- `tests/helpers/memory-feedback.store.ts`
- `tests/feedback.test.ts`
- `tests/feedback.store.test.ts`
- `docs/feedback.md`

Focused tests: `npm run test:feedback`. Full regression: `npm test`.
PostgreSQL integration checks must run only against `webnovel_test_db` using
`backend/.env.integration`.
