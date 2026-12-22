# Architecture

```text
┌─────────────────────────────────────────────────────────────┐
│ Browser: Station OS 2D command interface                     │
│ Rooms · agent roster · opportunity review · portfolio · logs  │
└───────────────────────────┬─────────────────────────────────┘
                            │ JSON API
┌───────────────────────────▼─────────────────────────────────┐
│ Node orchestration service                                   │
│ Policy checks · state machine · approval gates · audit log   │
└──────────────┬─────────────────────────────┬────────────────┘
               │                             │
       ┌───────▼────────┐            ┌───────▼────────┐
       │ Scout agent    │ ─────────▶ │ Analyst agent  │
       │ discovery      │ candidates │ validation     │
       └────────────────┘            └───────┬────────┘
                                            │
                                    ┌───────▼────────┐
                                    │ Owner review   │
                                    │ approve/reject │
                                    └───────┬────────┘
                                            │ approved only
                         ┌──────────────────▼──────────────────┐
                         │ Builder · Maker · Growth · Operator │
                         │ future gated execution workers      │
                         └─────────────────────────────────────┘
```

## State machine

`discovered → researching → validated → awaiting_review → approved_to_build → build_ready → launch_review → live → operating → scaling`

Rejection can occur during owner review. `approved_to_build` is not a public launch state. Launch and spending require distinct approval records.

## Data model (target Postgres)

- `businesses`: id, name, niche, status, capital_cap, actual_spend, profit_target, created_at.
- `opportunities`: id, business_id, offer, customer, pricing, acquisition, forecast, score, risks, status.
- `evidence`: id, opportunity_id, claim, source_url, retrieved_at, excerpt, confidence, evidence_type.
- `agents`: id, name, role, model, permissions, status.
- `tasks`: id, agent_id, business_id, type, input, output, status, retry_count, timestamps.
- `approvals`: id, business_id, action, spend_cap, decision, decided_by, decided_at, audit_payload.
- `ledger`: id, business_id, category, amount, currency, approved_by, occurred_at.
- `events`: id, actor, event_type, payload, occurred_at.

The current MVP stores its small development state in `data/station.json`; migrate to Postgres before multi-user or hosted use.
