# ============================================
#   CERTIFICATE RENEWAL AUTOMATION SYSTEM
#   Simulating Venafi-style Auto Renewal
# ============================================

$allCerts = Get-ChildItem Cert:\LocalMachine\My
$totalCerts = $allCerts.Count
$renewed = 0
$healthy = 0
$critical = 0

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "   CERTIFICATE RENEWAL AUTOMATION SYSTEM   " -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Scan started: $(Get-Date -Format 'dd-MM-yyyy HH:mm:ss')" -ForegroundColor Cyan
Write-Host "  Total certificates found: $totalCerts" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

foreach ($cert in $allCerts) {
    $daysLeft = ($cert.NotAfter - (Get-Date)).Days
    $name = $cert.Subject.Replace("CN=", "")

    if ($daysLeft -le 7) {
        $critical++
        Write-Host "  [CRITICAL] $name" -ForegroundColor Red
        Write-Host "             Expires in $daysLeft days -- Renewing immediately..." -ForegroundColor Red
        
        New-SelfSignedCertificate -DnsName $name `
            -CertStoreLocation "cert:\LocalMachine\My" | Out-Null
        
        Write-Host "             Renewed successfully!" -ForegroundColor Green
        Write-Host ""
        $renewed++

    } elseif ($daysLeft -le 30) {
        Write-Host "  [WARNING]  $name" -ForegroundColor Yellow
        Write-Host "             Expires in $daysLeft days -- Renewing now..." -ForegroundColor Yellow
        
        New-SelfSignedCertificate -DnsName $name `
            -CertStoreLocation "cert:\LocalMachine\My" | Out-Null
        
        Write-Host "             Renewed successfully!" -ForegroundColor Green
        Write-Host ""
        $renewed++

    } else {
        $healthy++
    }
}

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "   RENEWAL SUMMARY                         " -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Total Scanned  : $totalCerts certificates" -ForegroundColor White
Write-Host "  Healthy        : $healthy certificates" -ForegroundColor Green
Write-Host "  Renewed        : $renewed certificates" -ForegroundColor Yellow
Write-Host "  Critical Fixed : $critical certificates" -ForegroundColor Red
Write-Host "  Scan Completed : $(Get-Date -Format 'dd-MM-yyyy HH:mm:ss')" -ForegroundColor White
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""