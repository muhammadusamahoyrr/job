$process = Get-NetTCPConnection -LocalPort 5000 -ErrorAction SilentlyContinue | Where-Object {$_.State -eq 'Listen'}
if ($process) {
    $pid = $process.OwningProcess
    Write-Host "Killing process $pid on port 5000..."
    Stop-Process -Id $pid -Force
    Write-Host "Process killed successfully!"
} else {
    Write-Host "No process found listening on port 5000"
}
