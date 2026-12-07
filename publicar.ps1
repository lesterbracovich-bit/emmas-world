Set-Location $PSScriptRoot
Write-Host "Subiendo la pagina de Emma's World a GitHub..." -ForegroundColor Cyan
git push -u origin main
if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "¡Listo! Ahora sigue estos 2 pasos en tu navegador:" -ForegroundColor Green
    Write-Host "1. Activa GitHub Pages: https://github.com/lesterbracovich-bit/emmas-world/settings/pages"
    Write-Host "   (Branch: main -> Folder: / (root) -> Save)"
    Write-Host "2. Sube EmmaWorld.apk en Releases: https://github.com/lesterbracovich-bit/emmas-world/releases/new"
    Write-Host "   (Tag: v1.3 -> arrastra QR_Cumpleanos_Emma/EmmaWorld.apk -> Publish release)"
    Write-Host ""
    Write-Host "Tu pagina quedara activa en: https://lesterbracovich-bit.github.io/emmas-world/" -ForegroundColor Yellow
} else {
    Write-Host ""
    Write-Host "No se pudo subir todavia. Verifica que ya creaste el repositorio vacio en:" -ForegroundColor Yellow
    Write-Host "https://github.com/new (Nombre exacto: emmas-world, Publico, sin README ni .gitignore)"
}
Read-Host "Presiona Enter para cerrar"
