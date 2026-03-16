# saturday_push.ps1
Set-Location "C:\101510\functions"
git add -A && git commit -m "weekly: $(Get-Date -Format 'yyyy-MM-dd')" && git push