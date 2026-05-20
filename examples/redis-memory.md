# Redis Memory Example

Redis can be useful for short-lived memory in support workflows.

Example uses:

- remember the last menu option selected by a user
- keep a temporary conversation summary
- rate-limit repeated messages
- store a short protocol lookup

## Key Pattern

Use predictable names with expiration:

```text
session:whatsapp:559999999999
rate-limit:whatsapp:559999999999
summary:ticket:12345
```

## Example Value

```json
{
  "phone": "559999999999",
  "lastIntent": "document_request",
  "lastMessageAt": "2026-05-20T12:00:00.000Z",
  "summary": "User asked for a school declaration."
}
```

## Expiration

For most support flows, temporary memory should expire.

Examples:

- session state: 30 minutes
- rate limit counter: 1 minute
- short summary: 24 hours

Important records should go to PostgreSQL or another durable database.

## n8n Flow Idea

1. Receive WhatsApp message.
2. Build Redis key from the phone number.
3. Read existing session.
4. Route message based on current context.
5. Save updated context with expiration.
6. Store important events in PostgreSQL.
