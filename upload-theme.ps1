$fileDir = 'D:\Ecell\Documents\theme-Ecell_GHC'
$zipFile = "$fileDir\GHCTheme.zip"
if (Test-Path $zipFile) 
{
  Remove-Item $zipFile
}
Add-Type -A System.IO.Compression.FileSystem
[IO.Compression.ZipFile]::CreateFromDirectory("D:\Ecell\Documents\theme-Ecell_GHC\GHCTheme", $zipFile)
scp "$fileDir\GHCTheme.zip" ec2-user@52.24.240.55:/home/ec2-user/
Remove-Item $zipFile
ssh aws_bastion "scp GHCTheme.zip 10.0.41.104:/var/www/html/app/design/frontend/Ecell/"
ssh aws_bastion "ssh 10.0.41.104 '/home/ec2-user/update-theme.sh'"
#
# Sign Script after Save!!
# Set-AuthenticodeSignature -FilePath D:\Ecell\Documents\theme-Ecell_GHC\upload-theme.ps1 -Certificate (Get-ChildItem -Path Cert:\CurrentUser\My\ -CodeSigningCert)
#
# SIG # Begin signature block
# MIIFqQYJKoZIhvcNAQcCoIIFmjCCBZYCAQExCzAJBgUrDgMCGgUAMGkGCisGAQQB
# gjcCAQSgWzBZMDQGCisGAQQBgjcCAR4wJgIDAQAABBAfzDtgWUsITrck0sYpfvNR
# AgEAAgEAAgEAAgEAAgEAMCEwCQYFKw4DAhoFAAQUoY0wliJ3M6Kaz/egZGp6bPOr
# FLugggM8MIIDODCCAiCgAwIBAgIQSDd09s7AJIdOQu3lYCg2MTANBgkqhkiG9w0B
# AQsFADAiMSAwHgYDVQQDDBdib2JieWR5Z3Vhem9odWRnaW5zLmNvbTAeFw0xOTEx
# MDUwMjI3NDdaFw0yMDExMDUwMjQ3NDdaMCIxIDAeBgNVBAMMF2JvYmJ5ZHlndWF6
# b2h1ZGdpbnMuY29tMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAtiq/
# B34iTtfjYEF5KdodU2F5iDRCEj3cV+cBBPbNgOXoNXKnCAmyOMoBHYqc5N9UM2jg
# zaIBOdKutsPg7Hc65r9P6CVI2Yer0YGb3ipLOqkvymnKl8gWLtWBM5nhtZ+gjuFG
# HfRKpZM2GJDuGbW7yLaPpgvT4LDmq3N9smT4fLRbkCZ8RAm51B0x37KP4z6m2JMw
# 13WA5w6LVFsm0OEXksnx+1UmU3qg9DFPKIrtIjHi11Vc6OBBNoZeB30qFZU5s/nv
# 3h3AZo4flCe4nCr72PcTkJMXc8XVF8EUP2jSBuiKU0sDBOKoLqvhI76vCggKQ0//
# qBL+8pc3JpVNkGMEOQIDAQABo2owaDAOBgNVHQ8BAf8EBAMCB4AwEwYDVR0lBAww
# CgYIKwYBBQUHAwMwIgYDVR0RBBswGYIXYm9iYnlkeWd1YXpvaHVkZ2lucy5jb20w
# HQYDVR0OBBYEFDkYyTSz1vdpW+OXosg99uHyKTCkMA0GCSqGSIb3DQEBCwUAA4IB
# AQBrg84FpyCxxxxaZ3cgOInKzPQC1uMpF1VCKKM/IBZaLqKNKVojdzivOABMU4F9
# 90ud4TSulZtLCTzuai1j5djt9Vk8RDOA5NAM6KB/KOYO+YJThnkIc8yc5krzkNoR
# ZBcP2hVKmDUpvZw1QwuWA97pAcVPb5Igg9JiGQuqy0cq+eE+otTR766wBPLm8kWc
# pCtJ72SEbEyg1zSl4/mcxG5SKMZmRIck5YgeLtTZ6P1vNNveSZ9gUOfJoG45L+4o
# 9qVZvuExU98FIjCzJXN70NsKtgUmDgmQm3xOlfDGJ5+TqH3R+ckElxsofbHtyh40
# jjSR+Vifup6Lbo4O52cbnq04MYIB1zCCAdMCAQEwNjAiMSAwHgYDVQQDDBdib2Ji
# eWR5Z3Vhem9odWRnaW5zLmNvbQIQSDd09s7AJIdOQu3lYCg2MTAJBgUrDgMCGgUA
# oHgwGAYKKwYBBAGCNwIBDDEKMAigAoAAoQKAADAZBgkqhkiG9w0BCQMxDAYKKwYB
# BAGCNwIBBDAcBgorBgEEAYI3AgELMQ4wDAYKKwYBBAGCNwIBFTAjBgkqhkiG9w0B
# CQQxFgQUqBv2CAW4axdsxo8I77qSPpBqCq0wDQYJKoZIhvcNAQEBBQAEggEAWKJ+
# lxGtyiY5ajMDYH59l0YNV+f3IFSsN2IXf+d9uc2fhhACFjaP+zn47M6Thi546IEE
# oSEUT/SfcrzB6Af4GU5K4n3/iwhsfsCE2vm1lhAaYDq39mlXfttWgQC4ILzkccBJ
# kEmrskqhGdg7cyFQbjql8fTrPjsJyBokgewjJ1bC38H8u5yMBog4eeMJ7SaMRSXn
# cQH//tq3G8c9I80i0eYhL8evYeoHcoJ6WPgQ+9gPx77aX+v/jAzLNLOhfIpr8yLh
# Zb+7dWqZjR9HFd2LmenzWtFzZNbwxzGiUROa8bGqlO4G4PGS7tninNhJIvzhJGhb
# SFMSsJVwwKzurwNsTw==
# SIG # End signature block
