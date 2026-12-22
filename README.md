# Station OS — Micro-business Workforce

A runnable first MVP for a small-business discovery and owner-approval platform. The 2D pixel-art station is the control surface; the Node service owns state and orchestrates Scout and Analyst. It starts in clearly labelled demo mode and can use the OpenAI Responses API when an API key is configured.

## Locked operating policy

- Portfolio capacity: 3 businesses.
- Maximum initial cash budget per business: £100.
- Screening target: at least £1,000 monthly operating profit (not guaranteed; must be evidenced).
- Owner approval required before a business is approved to build.
- Approval only reserves a slot. It does **not** spend money, publish a listing, contact customers or launch anything.

## Run locally

Requires Node.js 20 or newer. No npm dependencies are needed.

```bash
cp .env.example .env
# Optional: add OPENAI_API_KEY and choose OPENAI_MODEL in .env
node --env-file=.env server.mjs
```

Open http://localhost:3030. If you omit the key, demo candidates are shown with explicit warnings; they are illustrative workflow fixtures, not researched opportunities.

## Current capabilities

- Pixel-art station with selectable rooms and animated agent sprites.
- Seven department roles: Ultron, Scout, Analyst, Builder, Maker, Growth and Operator.
- Server-backed portfolio, opportunity queue and activity log persisted in `data/station.json`.
- Scout opportunity generation and Analyst screening using two separate model calls when configured.
- Owner review, approve/reject controls and three-slot enforcement.
- £100 startup-cap validation on approval.
- No automatic spending, external publishing, customer outreach or business launch.

## Important limitations

This is a first operational MVP, not a fully autonomous business operator. The current implementation does not browse the live web, verify market evidence, create websites, send outreach, process payments, fulfil orders or provide persistent background workers. Model-generated market assumptions must be independently checked. The `evidence` field is not proof. The interface's character movement is illustrative and is not a live trace of model execution.

To make this production-grade, add:

1. Web research connectors with source URLs, retrieval dates and evidence records.
2. A durable queue (e.g. Redis/BullMQ) and worker processes for long-running jobs.
3. Supabase/Postgres with user authentication, row-level security, audit events and backups.
4. A per-business execution sandbox, secrets vault and scoped permissions.
5. Real integrations for domain/hosting, analytics, email, CRM, payment and fulfilment, each behind explicit approval gates.
6. Monitoring, retries, rate limits, budget ledger, human escalation and kill switch.
7. A real Phaser scene or equivalent with pathfinding and agent state events, replacing the lightweight canvas animation.

## API

- `GET /api/state` — portfolio, opportunity queue, activity and mode.
- `POST /api/discover` — run Scout then Analyst, or load demo fixtures.
- `POST /api/opportunities/:id` with `{"action":"approve"}` — owner approval and reserve a business slot.
- `POST /api/opportunities/:id` with `{"action":"reject"}` — reject a candidate.
- `POST /api/brief` — add a station brief event.

## Security notes

Keep `.env` private and never commit API keys. The local MVP has no authentication and is intended for localhost development only. Do not expose it publicly until authentication, CSRF protection, rate limiting, secure secret storage and deployment hardening are implemented. Do not give agents payment credentials or unrestricted browser access.
