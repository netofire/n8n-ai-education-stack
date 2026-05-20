# Workflows

This folder contains example n8n workflows.

They are starting points, not production-ready automations.

## How to Use

1. Open n8n.
2. Go to workflows.
3. Import one `.json` file.
4. Review every node.
5. Replace credentials and placeholder URLs.
6. Test with fake data.
7. Only then adapt it to real work.

## Included Examples

- `whatsapp-orchestrator.example.json`: receives a WhatsApp-style webhook and routes the message.
- `document-automation.example.json`: receives a document request and prepares a simple response.
- `backup-cleanup.example.json`: scheduled cleanup logic for old backup records.

## Safety

Before using these workflows with real people:

- remove sample credentials
- check webhook exposure
- review logs
- define data retention
- document who is responsible for each workflow
