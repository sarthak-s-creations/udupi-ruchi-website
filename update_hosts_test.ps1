$hostsPath = "$env:windir\System32\drivers\etc\hosts"
$entry = "`r`n127.0.0.1`tudupi.test"
$content = Get-Content $hostsPath -Raw

# Clean up any bad previous attempts
$newContent = $content -replace '(?m)^.*udupi-ruchi\.local.*$', ''
Set-Content -Path $hostsPath -Value $newContent

# Add the new .test domain
Add-Content -Path $hostsPath -Value $entry
ipconfig /flushdns | Out-Null
Write-Host "Success! udupi.test is configured. You can close this window now." -ForegroundColor Green
Start-Sleep -Seconds 5
