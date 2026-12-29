$ErrorActionPreference = "Stop"
$issues = @()
foreach ($htmlPath in @("index.html", "web/k8s-gcp-architecture.html")) {
    if (Test-Path $htmlPath) {
        $content = Get-Content -Raw $htmlPath
        if ($content -match 'https?://(cdn\.|unpkg\.|cdnjs\.|fonts\.googleapis\.com)') {
            $issues += "External CDN link detected in $htmlPath."
        }
        if ($content -match '\sonclick\s*=') {
            $issues += "Inline onclick handler detected in $htmlPath."
        }
    }
}
if ($issues.Count -gt 0) {
    $issues | ForEach-Object { Write-Host "[FAIL] $_" -ForegroundColor Red }
    exit 1
}
Write-Host "[PASS] Zero-dependency & event delegation checks passed." -ForegroundColor Green
