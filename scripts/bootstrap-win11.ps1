foreach ($tool in @("docker", "kubectl", "agy", "claude", "vercel")) {
    if (Get-Command $tool -ErrorAction SilentlyContinue) {
        Write-Host "[OK] $tool found" -ForegroundColor Green
    } else {
        Write-Warning "[MISSING] $tool not found on PATH"
    }
}
