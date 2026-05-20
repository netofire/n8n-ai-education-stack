# Architecture

This project is organized around a small self-hosted automation stack.

It is not meant to be a complete platform. The idea is to show practical building blocks that can be reused by schools and public-sector teams with limited time and budget.

## Basic Components

```text
User or staff member
        |
        v
WhatsApp gateway / webhook
        |
        v
      n8n
        |
        +--> PostgreSQL for structured records
        |
        +--> Redis for short-lived memory and queues
        |
        +--> AI provider for text understanding or support drafts
        |
        +--> documents, emails, backups or internal systems
```

## n8n

n8n is the main orchestration layer. It receives events, calls services, formats data and routes work between systems.

Good uses:

- receive webhook events
- normalize form or chat data
- create documents from templates
- call AI APIs
- save records in PostgreSQL
- send notifications

Avoid putting too much business logic into one huge workflow. Smaller workflows are easier to test and maintain.

## PostgreSQL

PostgreSQL is used for information that needs structure and history:

- support requests
- document requests
- automation logs
- webhook events
- backup reports

The example schema in `examples/postgres-schema.sql` is intentionally small.

## Redis

Redis is used for temporary state:

- short conversation memory
- simple rate-limit counters
- short-lived session data
- queue-like coordination between steps

Do not treat Redis as the only copy of important information.

## WhatsApp Gateway

The examples mention Evolution API because it is common in Brazilian automation projects.

Any WhatsApp gateway should be handled with care:

- get consent
- avoid spam
- log only what is needed
- protect phone numbers
- test with non-production numbers first

## AI Agents

AI agents in this project are helpers, not decision makers.

Useful tasks:

- draft answers
- classify requests
- summarize long messages
- extract fields from text
- suggest next steps for support teams

For public-sector or school use, a human should review sensitive outputs.
