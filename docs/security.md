# Security

This project deals with workflows that may touch personal data, phone numbers, school documents and internal processes.

Security does not need to be fancy, but it needs to be taken seriously.

## Basic Rules

- Never commit `.env`.
- Never commit API keys, tokens, passwords or real phone numbers.
- Use strong passwords for n8n, PostgreSQL and Redis.
- Keep n8n behind HTTPS when exposed to the internet.
- Limit who can access the n8n editor.
- Review workflows before importing them.
- Keep backups encrypted when they contain sensitive data.

## Webhooks

Webhook URLs can act like passwords.

For public endpoints:

- use secret tokens
- validate request headers when possible
- reject unknown sources
- log failures without exposing sensitive content
- rotate URLs or tokens if they leak

## WhatsApp Data

WhatsApp conversations can include sensitive information.

Recommended practices:

- ask for consent before storing messages
- store the minimum data needed
- avoid sending confidential data automatically
- mask phone numbers in logs when possible
- define retention rules for old messages

## AI Usage

Before sending content to an AI provider, ask:

- Does this include personal data?
- Is it necessary to send the full message?
- Can the content be summarized or masked first?
- Does a human need to review the result?

AI output should support staff. It should not replace human judgment in sensitive cases.

## Production Checklist

- HTTPS enabled
- backups tested
- secrets stored outside Git
- admin accounts limited
- logs reviewed
- updates planned
- recovery procedure documented
