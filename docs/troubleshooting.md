# Troubleshooting

This page collects common problems that happen in small self-hosted automation setups.

## n8n Does Not Start

Check container logs:

```bash
docker compose -f docker-compose.example.yml logs n8n
```

Common causes:

- invalid `.env` values
- PostgreSQL is not ready yet
- port `5678` is already in use
- wrong file permissions on mounted volumes

## Cannot Login to n8n

Check these values in `.env`:

```text
N8N_BASIC_AUTH_USER
N8N_BASIC_AUTH_PASSWORD
```

If this is a real server, do not disable authentication.

## Webhook Does Not Receive Messages

Check:

- the workflow is active
- the webhook URL matches the public URL
- `WEBHOOK_URL` is correct
- the WhatsApp gateway can reach the server
- firewall rules allow the request

For local tests, tools like ngrok or Cloudflare Tunnel can help, but use them carefully with sensitive data.

## PostgreSQL Connection Fails

Check:

- database name
- username
- password
- service name
- container health

Inside Docker Compose, the hostname is usually the service name:

```text
postgres
```

## Redis Connection Fails

Check:

- Redis password
- host value
- port value
- whether the client is configured to authenticate

## AI API Calls Fail

Common causes:

- missing API key
- wrong provider configuration
- rate limits
- blocked billing
- sending too much text in one request

Log only what is needed. Avoid printing full sensitive prompts in production.
