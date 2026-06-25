@echo off
REM ============================================================
REM  Lance TradingView Desktop (version Microsoft Store)
REM  avec le port de debug CDP 9222 pour le pont MCP.
REM  Double-clique ce fichier au demarrage de ta session.
REM ============================================================

echo Fermeture des instances TradingView en cours...
taskkill /IM TradingView.exe /F >nul 2>&1
timeout /t 2 /nobreak >nul

echo Lancement de TradingView avec le port debug 9222...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$p=(Get-AppxPackage -Name '*TradingView*').InstallLocation; if(-not $p){Write-Host 'ERREUR: TradingView (Store) introuvable.' -ForegroundColor Red; exit 1}; $exe=Join-Path $p 'TradingView.exe'; Start-Process $exe -ArgumentList '--remote-debugging-port=9222','--remote-allow-origins=*'; Write-Host ('TradingView lance: '+$exe) -ForegroundColor Green"

echo.
echo Attends quelques secondes, ouvre un GRAPHIQUE dans TradingView,
echo puis reviens dans Claude et demande: "analyse Gold".
echo.
timeout /t 5 /nobreak >nul
