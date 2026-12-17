@echo off
rem Startet einen kleinen Webserver nur fuer diesen Rechner (localhost) und oeffnet die Karte.
rem Noetig, weil die MVG Abfragen aus direkt geoeffneten Dateien (file://) nicht beantwortet.
rem Das Fenster offen lassen, solange die Karte laufen soll. Beenden mit Strg+C oder Fenster schliessen.
cd /d "%~dp0"
if not exist "oepnv-live-muenchen.html" (
  echo Die Datei oepnv-live-muenchen.html muss im selben Ordner liegen wie diese Startdatei.
  pause
  exit /b 1
)
powershell -NoProfile -Command "$l=New-Object System.Net.HttpListener;$l.Prefixes.Add('http://localhost:8765/');try{$l.Start()}catch{Write-Host 'Port 8765 ist belegt oder gesperrt:' $_.Exception.Message;exit 1};Write-Host 'Server laeuft auf http://localhost:8765 - Fenster offen lassen.';Start-Process 'http://localhost:8765/oepnv-live-muenchen.html';while($l.IsListening){$c=$l.GetContext();$p=Join-Path (Get-Location) ([IO.Path]::GetFileName($c.Request.Url.LocalPath));if(Test-Path $p -PathType Leaf){$b=[IO.File]::ReadAllBytes($p);$c.Response.ContentType='text/html; charset=utf-8';$c.Response.ContentLength64=$b.Length;$c.Response.OutputStream.Write($b,0,$b.Length)}else{$c.Response.StatusCode=404};$c.Response.Close()}"
if errorlevel 1 pause
