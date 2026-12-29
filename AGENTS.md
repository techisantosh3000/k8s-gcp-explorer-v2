# AGENTS.md — K8s ↔ GCP Enterprise Architecture Explorer

## Hard Constraints
- **Zero External Dependencies**: Keep `index.html` and `web/k8s-gcp-architecture.html` pure HTML, CSS, and vanilla JS with no external CDNs.
- **GCP Console Theme**: Maintain the light Google Cloud aesthetic (`#f8f9fa` background, `#ffffff` surfaces, `#dadce0` borders, `#1a73e8` GCP blue accents).
- **Event Delegation Only**: Use `data-*` attributes; no inline `onclick` handlers.
- **Certificate Policy**: Restrict self-signed certificates strictly to local dev (`lab/`). Non-local GCP environments must use Google-Managed Trusted CA certificates.
- **Vercel Ready**: Keep `vercel.json` SPA rewrites pointing to `/index.html`.
