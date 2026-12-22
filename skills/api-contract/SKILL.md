---
name: api-contract
description: "Design or change an HTTP/RPC API and the data model behind it without breaking existing clients: resources, errors, pagination, versioning and migrations. Use when adding or changing endpoints, request/response shapes or database schema that clients depend on."
---

# API contract

A contract is everything a client can observe: paths, methods, fields, types, status codes, error shapes, ordering,
limits and timing guarantees. Change it on purpose.

## Classify the change first

| Change | Compatible? | How |
|---|---|---|
| Add an optional request field, a response field, an endpoint | Yes | Ship it; document it |
| Add a required request field | No | Make it optional with a default, or add a new version |
| Rename or remove a field or endpoint | No | Add the new one, deprecate the old, remove after clients move |
| Change a type, a meaning, a default or an error code | No | Treat as a new field or version |
| Tighten validation | Often no | Check real traffic or logs for values you would now reject |

State the classification in the plan. Breaking changes need the user's agreement.

## Design rules

- Follow the conventions the API already uses (naming case, envelope, error format, auth). Consistency beats taste.
- Resources are nouns; actions that are not CRUD get an explicit sub-resource or verb endpoint.
- Every list is paginated (cursor preferred) with a maximum page size.
- Errors have a stable machine-readable code, a human message and no internal details (stack traces, SQL).
- Writes that can be retried take an idempotency key or are naturally idempotent.
- Every endpoint states who may call it; authorization is checked server-side for each object, not only per route.
- Limits are explicit: body size, page size, rate.

## Data model and migrations

- Expand, migrate, contract: add the new column/table, backfill, switch reads and writes, then remove the old one in
  a later release.
- Never rewrite a large table in one transaction on a live system; batch the backfill.
- New non-null columns get a default or a backfill before the constraint.

## Deliverables

1. The contract change written down (OpenAPI/schema file if the repo has one, otherwise a short table in the PR).
2. Tests for success, validation failure, authorization failure and the compatibility of old requests.
3. A note in the changelog for any visible change, and a deprecation note with a timeline for removals.
