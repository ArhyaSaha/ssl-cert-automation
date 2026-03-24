# 70 healthy certs
1..70 | ForEach-Object {
    New-SelfSignedCertificate -DnsName "site$_.company.local" `
    -CertStoreLocation "cert:\LocalMachine\My" | Out-Null
}

# 20 certs expiring soon (within 30 days)
1..20 | ForEach-Object {
    New-SelfSignedCertificate -DnsName "expiring$_.company.local" `
    -NotAfter (Get-Date).AddDays((Get-Random -Minimum 5 -Maximum 29)) `
    -CertStoreLocation "cert:\LocalMachine\My" | Out-Null
}

# 10 critical certs (expiring within 7 days)
1..10 | ForEach-Object {
    New-SelfSignedCertificate -DnsName "critical$_.company.local" `
    -NotAfter (Get-Date).AddDays((Get-Random -Minimum 1 -Maximum 6)) `
    -CertStoreLocation "cert:\LocalMachine\My" | Out-Null
}

Write-Host "100 certificates generated successfully!" -ForegroundColor Green