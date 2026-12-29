# K8s ↔ GCP Enterprise Architecture Explorer

An interactive, zero-dependency single-page application (SPA) with a **Google Cloud Console** theme that maps Kubernetes native components to **GCP Enterprise (GKE)** services using an **Employee Management Service** as the reference workload.

Designed for **GCP Professional Cloud Architect (PCA)** study, architecture reviews, and hands-on local Kubernetes practice on Windows 11 (Docker Desktop / WSL2 / Minikube).

## Features

- **Dual, K8s Native, and GCP (GKE) View Modes** — Switch labels across the diagram to compare native Kubernetes primitives with managed GCP services.
- **Bidirectional Inspector** — Click any node to view its **What**, **Why**, **PCA Exam & Zero-Trust Notes** (Resource Scope, Trusted CA policy, Workload Identity, Private Service Connect, CMEK), and copyable YAML/`gcloud` snippets.
- **Live Request Flow Animation** — Traces an HTTPS request step by step from Cloud Armor WAF → Identity-Aware Proxy → GKE Gateway → Cloud Service Mesh → Employee API → Cloud SQL (via PSC).
- **Searchable Mapping Matrix** — Filter by layer, service, or scope; click any row to jump straight to that component in the inspector.
- **Local Windows 11 Practice Lab (`lab/`)** — Lightweight, non-root FastAPI Employee Management Service with Kubernetes manifests (`Namespace`, `ConfigMap`, `Deployment`, `Service`, `NetworkPolicy`).
- **AI CLI Integration** — Pre-configured with `AGENTS.md`, `CLAUDE.md`, `.agy/skills/`, and `.agy/hooks/` so you can extend nodes or audit security with `agy` or Claude Code.

## Project Structure

```text
.
├── index.html                        # Root SPA entry point served by Vercel
├── vercel.json                       # Vercel static SPA rewrite & security headers
├── AGENTS.md / CLAUDE.md             # Project guardrails for agy & Claude Code
├── .agy/
│   ├── settings.json                 # Hooks configuration
│   ├── skills/                       # arch-node-updater, pca-security-auditor, win11-lab-packager
│   └── hooks/post-edit-validate.ps1  # Checks zero-dependency, delegation, and cert rules
├── web/
│   └── k8s-gcp-architecture.html     # Mirror copy of the interactive explorer
├── lab/
│   ├── app/                          # FastAPI Employee Management Service
│   ├── Dockerfile                    # Non-root Python 3.12-slim image
│   └── k8s/                          # Local K8s manifests (00–04)
└── scripts/
    ├── bootstrap-win11.ps1           # Verifies docker, kubectl, agy, claude, vercel
    └── deploy-local.ps1              # Builds & deploys to local Kubernetes
```

## Deploy to Vercel (via GitHub)

1. Push this repository to GitHub.
2. In the **Vercel Dashboard**, click **Add New → Project** and import your GitHub repo.
3. Keep the default **Other** framework preset with **no build command** and **Root Directory** set to `./`.
   - `vercel.json` is already configured to rewrite routes to `/index.html` and add basic security headers.
4. Click **Deploy**. Every push to your default branch will automatically redeploy.

> **Embedding inside an existing Vercel hub project:** Copy `index.html` to `public/k8s-gcp/index.html` in the hub repo, or add a rewrite rule in the hub's `vercel.json` pointing `/k8s-gcp` to this deployment URL.

> **Note:** Only the static SPA (`index.html`) runs on Vercel. The `lab/` folder is strictly for local Kubernetes practice.

## Local Windows 11 Practice Lab

Requires Docker Desktop (with Kubernetes enabled) or Minikube on Windows 11.

```powershell
# 1. Verify required CLI tools
pwsh -File scripts/bootstrap-win11.ps1

# 2. Build local image and apply manifests (00–04)
pwsh -File scripts/deploy-local.ps1

# 3. Port-forward and test endpoints
kubectl -n employee-mgmt port-forward svc/employee-api-svc 8080:80
Invoke-RestMethod http://localhost:8080/healthz
Invoke-RestMethod http://localhost:8080/employees
```

## Extending with `agy` or Claude Code

Open a terminal in the project root and run `agy` or `claude`. Both tools will pick up the guardrails in `AGENTS.md` / `CLAUDE.md` (zero external CDNs, `data-*` event delegation, GCP Console theme, and Google-Managed Trusted CA certs for non-local environments).

After editing `index.html` or `lab/`, run the validation hook:

```powershell
pwsh -NoProfile -ExecutionPolicy Bypass -File .agy/hooks/post-edit-validate.ps1
```

## License

Licensed under the [MIT License](LICENSE).
