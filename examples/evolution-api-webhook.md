# Evolution API Webhook Example

This example shows the kind of payload a WhatsApp gateway may send to n8n.

Different Evolution API versions and configurations can change field names, so treat this as a guide.

## Example Payload

```json
{
  "event": "messages.upsert",
  "instance": "school-support",
  "data": {
    "key": {
      "remoteJid": "559999999999@s.whatsapp.net",
      "fromMe": false,
      "id": "EXAMPLE_MESSAGE_ID"
    },
    "message": {
      "conversation": "Oi, preciso de uma declaracao escolar."
    },
    "messageTimestamp": 1710000000,
    "pushName": "Example User"
  }
}
```

## Normalized Shape for n8n

Inside n8n, it helps to normalize the message before routing:

```json
{
  "phone": "559999999999",
  "name": "Example User",
  "message": "Oi, preciso de uma declaracao escolar.",
  "source": "whatsapp",
  "receivedAt": "2026-05-20T12:00:00.000Z"
}
```

## Practical Notes

- Do not store every raw message forever.
- Avoid logging full phone numbers in public logs.
- Keep a test instance separate from production.
- Validate that the webhook request really came from your gateway.
- Prefer simple routing first, then add AI classification only when needed.
