/*** 
ERROR: 
Message: SSL Provider: The certificate chain was issued by an authority that is not trusted.

Command Text: sp_MSactivate_auto_sub
Parameters:     @publication = GB_Pub
    @article = %
    @status = initiated

FIX:
-- PowerShell
$fqdn = [System.Net.Dns]::GetHostByName($env:COMPUTERNAME).HostName
$cert = New-SelfSignedCertificate `
  -DnsName $env:COMPUTERNAME, $fqdn, "localhost" `
  -CertStoreLocation Cert:\LocalMachine\My `
  -NotAfter (Get-Date).AddYears(2)

# Trust it machine-wide
Export-Certificate -Cert $cert -FilePath C:\sqlcert.cer
Import-Certificate -FilePath C:\sqlcert.cer -CertStoreLocation Cert:\LocalMachine\Root

1. Assign it to SQL Server: open SQL Server Configuration Manager → SQL Server Network Configuration → Protocols for MSSQLSERVER → Properties → Certificate tab, select the certificate, and apply. This also sets the private-key permissions for the service account.
2. Restart the SQL Server service and SQL Agent.
3. Connect using the server name that's in the certificate (the machine name or FQDN, not an IP address). A name mismatch gives the same error.
*/