$hostsPath = "$env:windir\System32\drivers\etc\hosts"
$entry = "`n127.0.0.1`tudupi-ruchi.local"
$content = Get-Content $hostsPath -Raw
if ($content -notmatch "udupi-ruchi.local") {
    try {
        Add-Content -Path $hostsPath -Value $entry -ErrorAction Stop
        Write-Host "Success! Added udupi-ruchi.local to hosts file." -ForegroundColor Green
    } catch {
        Write-Host "Error writing to hosts file. Ensure your antivirus didn't block this." -ForegroundColor Red
    }
} else {
    Write-Host "The udupi-ruchi.local entry is already perfectly placed in your hosts file." -ForegroundColor Yellow
}
Write-Host "Flushing DNS Cache..."
ipconfig /flushdns | Out-Null
Write-Host "Done! You can close this blue window now, or it will close itself in 5 seconds." -ForegroundColor Cyan
Start-Sleep -Seconds 5
