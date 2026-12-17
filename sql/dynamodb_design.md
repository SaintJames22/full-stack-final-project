# DynamoDB Table & Query Design

## Key Schema
- **Partition Key (`HASH`):** `userId` (String) — groups items by user so queries target a single partition key rather than scanning the full table.
- **Sort Key (`RANGE`):** `createdAt` (String, ISO-8601 timestamp) — orders items chronologically per `userId` and supports range or prefix conditions in `Query`.

## Intended Operations
- **GetItem:** Fetches one exact item by supplying both `userId` and `createdAt`.
- **Query:** Fetches items for a specific `userId` using a key condition expression on `userId` (and optional sort key filtering on `createdAt`).

## Lab Environment Note
In this AWS Academy / Vocareum (`voclabs`) environment, `aws dynamodb list-tables` returned `[]` and `aws dynamodb create-table` returned `AccessDeniedException` due to IAM policy permissions on the lab role.
