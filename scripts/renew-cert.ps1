$cert= Get-ChildItem Cert:\LocalMachine\My | 
	Where-Object { $_.Subject -like "*demosite.local*" } | 
	Sort-Object NotAfter -Descending |
	Select-Object -First 1

$expiryDate = $cert.notAfter
$today = Get-Date
$daysLeft = ($expiryDate - $today).Days

Write-Host "Certificate expires in $daysLeft days"

if ($daysLeft -lt 30){
	Write-Host "Renewing Certificate.. "
	$newCert = NewSelfSignedCertificate -DnsName "demosite.local" `
	-CertStoreLocation "cert:\LocalMachine\My"

	$binding = Get-WebBinding -Name "DemoSite" -Protocol https
	$binding.AddSslCertificate($newCert.Thumbprint,"My")

	Write-Host "Certificate renewed successfully! New Expiry: $($newCert.NotAfter)"
}else{
	Write-Host "Certificat is fine. No Renewal needed."
}