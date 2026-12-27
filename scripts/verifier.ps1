# Affiche en un seul écran les preuves demandées (à capturer).
# Usage : powershell -ExecutionPolicy Bypass -File .\scripts\verifier.ps1 [-Port 8080]
param([int]$Port = 8080)
$url = "http://localhost:$Port"

Write-Host "`n=== Service (docker compose ps) ===" -ForegroundColor Cyan
docker compose ps
Write-Host "`n=== Image réellement exécutée ===" -ForegroundColor Cyan
$id = docker compose ps -q web
if (-not $id) { Write-Host "Aucun conteneur web actif : docker compose up -d" -ForegroundColor Red; exit 1 }
docker inspect $id --format "{{.Config.Image}} | {{.Image}}"
Write-Host "`n=== /health.php ===" -ForegroundColor Cyan
$sante = Invoke-RestMethod "$url/health.php"
$sante | ConvertTo-Json
$erreurs = 0
foreach ($page in "/", "/info.php") {
    $code = 0
    try { $code = (Invoke-WebRequest "$url$page" -UseBasicParsing).StatusCode } catch { Write-Host $_.Exception.Message }
    Write-Host "$page : HTTP $code"
    if ($code -ne 200) { $erreurs++ }
}
if ($sante.status -ne "ok") { $erreurs++ }
if ($erreurs -eq 0) { Write-Host "`nSERVICE VALIDE, version $($sante.version)" -ForegroundColor Green }
else { Write-Host "`n$erreurs vérification(s) en échec" -ForegroundColor Red; exit 1 }
