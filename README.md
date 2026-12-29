# K8s ↔ GCP Enterprise Architecture Explorer (Vercel SPA)

GCP Console-themed, zero-dependency interactive SPA mapping Kubernetes native components to GCP Enterprise (GKE) services for the **Employee Management Service**, bundled with `agy` / Claude Code skills, hooks, and a local Windows 11 Kubernetes practice lab.

## Deploy to Vercel (Standalone)
1. Push this repository to GitHub (or deploy directly with the Vercel CLI).
2. `vercel.json` is already configured at the root to serve `index.html` as a static SPA with zero build step.
   ```powershell
   npm i -g vercel
   vercel --prod
   ```

## Embed Under an Existing Hub Project
- Copy `index.html` to `public/k8s-gcp/index.html` in your hub repo so Vercel serves it at `/k8s-gcp`, **or** add a rewrite rule in your hub's `vercel.json`.

## Local Windows 11 K8s Lab (`lab/` & `scripts/`)
```powershell
pwsh -File scripts/bootstrap-win11.ps1
pwsh -File scripts/deploy-local.ps1
```
