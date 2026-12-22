# Cloud deployment status

The archive is a local MVP. This folder now includes a container definition, a Render blueprint, and a first owner-password gate. These files prepare a deployment; they do not create cloud resources.

## Deployment requirements

- A Render account and a connected private Git repository containing this folder.
- Render Starter web service plus a 1 GB persistent disk. Both may incur charges; do not apply the blueprint until the owner accepts the current price shown by Render.
- A strong owner password and a secret session signing key. Enter them only in Render's secret fields. `SESSION_SECRET` must contain at least 32 characters. Render can generate one.
- Optional OpenAI API key, entered only in Render's secret field. No key means the app stays in demo mode. Model calls incur separate usage charges.

## Current limitations before production use

- State is still a single JSON file on a mounted disk, not managed Postgres. The MVP is single-instance and does not provide database backups, transaction safety, or durable job orchestration.
- Discovery is owner-triggered and runs as a persisted background job, with queued/running/completed/failed status. It is not a recurring autonomous schedule; a service restart marks an in-flight scan interrupted so it can be safely retried by the owner. The screen's character movement is illustrative. The MVP does not have live web research or evidence provenance.
- The owner gate is a single shared password with in-memory sessions. It is suitable only as an initial private-access layer behind HTTPS, not multi-user identity or a full production authentication system. Restarting the service expires sessions.
- There is no external business action connector. Spending and launch remain unavailable and require separate explicit owner approval in any future implementation.

For a durable production release, migrate state and task queues to managed Postgres with backups, add a separately deployed worker and owner identity provider, and add alerting and operational runbooks. Those services and any API integrations require separate cost approval.
