$ErrorActionPreference = "Stop"
docker build -t employee-api:1.0 ./lab
kubectl apply -f ./lab/k8s/00-namespace.yaml
kubectl apply -f ./lab/k8s/
kubectl -n employee-mgmt rollout status deployment/employee-api --timeout=60s
Write-Host "Ready! Run: kubectl -n employee-mgmt port-forward svc/employee-api-svc 8080:80" -ForegroundColor Cyan
