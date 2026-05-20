# Installation

This guide is for a local or small server setup.

Use it as a starting point, not as a final production checklist.

## Requirements

- Docker
- Docker Compose
- Git
- basic knowledge of terminal commands
- an n8n instance or the example Compose stack

## Steps

1. Clone the repository.

```bash
git clone https://github.com/YOUR-USER/n8n-ai-agent-education-stack.git
cd n8n-ai-agent-education-stack
```

2. Create your environment file.

```bash
cp .env.example .env
```

3. Edit `.env`.

Replace every `change-me` value. Use long random passwords and a strong `N8N_ENCRYPTION_KEY`.

4. Start the stack.

```bash
docker compose -f docker-compose.example.yml up -d
```

5. Open n8n.

```text
http://localhost:5678
```

6. Import a workflow from `workflows/`.

Start with one example. Read it, test it, then adapt it.

## First Test

For the first run, avoid real student, staff or citizen data.

Use fake names, fake phone numbers and a test WhatsApp instance.

## Stopping the Stack

```bash
docker compose -f docker-compose.example.yml down
```

To remove volumes, be careful. This deletes local data:

```bash
docker compose -f docker-compose.example.yml down -v
```
