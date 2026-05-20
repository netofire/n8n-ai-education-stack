# n8n-ai-agent-education-stack

Practical open-source examples for schools and public-sector teams using n8n, Docker, WhatsApp integrations and AI agents.

This is a small and growing project by Manoel Sena, based on real problems from technology work with schools and public-sector organizations in Brazil.

The goal is simple: collect examples, documentation and templates that small technical teams can adapt without starting from zero.

## What This Project Covers

- n8n workflows for administrative automation
- Docker examples for self-hosted services
- WhatsApp webhook integration patterns
- Document automation ideas
- Backup and cleanup routines
- Redis memory examples for AI agents
- Basic PostgreSQL schemas for operational workflows
- Practical security notes for small teams

## Who This Is For

This repository is for people who work close to real operations:

- school IT teams
- municipal technology teams
- small public-sector support teams
- technical coordinators
- automation builders who need practical examples

It is not a finished product. It is a working stack of examples that can be copied, changed and improved.

## Repository Structure

```text
.
|-- docs/
|   |-- architecture.md
|   |-- installation.md
|   |-- roadmap.md
|   |-- security.md
|   `-- troubleshooting.md
|-- examples/
|   |-- evolution-api-webhook.md
|   |-- postgres-schema.sql
|   `-- redis-memory.md
|-- workflows/
|   |-- README.md
|   |-- backup-cleanup.example.json
|   |-- document-automation.example.json
|   `-- whatsapp-orchestrator.example.json
|-- .env.example
|-- docker-compose.example.yml
|-- LICENSE
`-- README.md
```

## Quick Start

1. Copy `.env.example` to `.env`.
2. Review the values and replace all placeholders.
3. Start from `docker-compose.example.yml`.
4. Import one workflow from the `workflows/` folder into n8n.
5. Test with fake data before using anything in production.

See [docs/installation.md](docs/installation.md) for more details.

## Important Notes

- Do not commit real credentials, tokens or phone numbers.
- Review every workflow before importing it into a live n8n instance.
- Treat WhatsApp integrations carefully. Respect consent, privacy and local rules.
- These examples are intentionally simple so they are easier to understand.

## Status

Early stage. The project is public-facing, but still being organized.

The current focus is documentation and reusable examples. Real production setups will usually need stronger security, monitoring, backups and access controls.

## License

MIT License. See [LICENSE](LICENSE).
