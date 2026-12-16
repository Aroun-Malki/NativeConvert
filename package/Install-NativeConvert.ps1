[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)][string]$CertificatePath,
    [Parameter(Mandatory = $true)][string]$PackagePath,
    [Parameter(Mandatory = $true)][string]$ExpectedThumbprint,
    [Parameter(Mandatory = $true)][version]$PackageVersion
)

$ErrorActionPreference = 'Stop'

if (-not (Test-Path -LiteralPath $CertificatePath -PathType Leaf)) {
    throw "Signing certificate not found: '$CertificatePath'."
}
if (-not (Test-Path -LiteralPath $PackagePath -PathType Leaf)) {
    throw "MSIX package not found: '$PackagePath'."
}

$certificate = [System.Security.Cryptography.X509Certificates.X509Certificate2]::new($CertificatePath)
$thumbprint = $certificate.Thumbprint.Replace(' ', '').ToUpperInvariant()
if ($thumbprint -ne $ExpectedThumbprint.Replace(' ', '').ToUpperInvariant()) {
    throw 'The bundled signing certificate does not match the certificate used to build this installer.'
}

$rootCertificate = Get-ChildItem Cert:\CurrentUser\Root |
    Where-Object { $_.Thumbprint -eq $thumbprint } |
    Select-Object -First 1
if ($null -eq $rootCertificate) {
    Import-Certificate -FilePath $CertificatePath -CertStoreLocation Cert:\CurrentUser\Root | Out-Null
    Write-Output 'NativeConvert signing certificate added to the current user trusted root store.'
}

$trustedCertificate = Get-ChildItem Cert:\CurrentUser\TrustedPeople |
    Where-Object { $_.Thumbprint -eq $thumbprint } |
    Select-Object -First 1
if ($null -eq $trustedCertificate) {
    Import-Certificate -FilePath $CertificatePath -CertStoreLocation Cert:\CurrentUser\TrustedPeople | Out-Null
    Write-Output 'NativeConvert signing certificate added to the current user trust store.'
}

$installedPackage = Get-AppxPackage -Name 'NativeConvert.Dev' -ErrorAction SilentlyContinue |
    Sort-Object { [version]$_.Version } -Descending |
    Select-Object -First 1

if ($null -eq $installedPackage -or [version]$installedPackage.Version -lt $PackageVersion) {
    Add-AppxPackage -Path $PackagePath
    Write-Output "NativeConvert MSIX $PackageVersion installed."
}
elseif ([version]$installedPackage.Version -eq $PackageVersion) {
    Write-Output "NativeConvert MSIX $PackageVersion is already installed."
}
else {
    Write-Output "A newer NativeConvert MSIX ($($installedPackage.Version)) is already installed."
}

$legacyVerbs = @(
    'Registry::HKEY_CURRENT_USER\Software\Classes\*\shell\NativeConvert',
    'Registry::HKEY_CURRENT_USER\Software\Classes\Directory\shell\NativeConvert',
    'Registry::HKEY_CURRENT_USER\Software\Classes\SystemFileAssociations\.png\shell\NativeConvert',
    'Registry::HKEY_CURRENT_USER\Software\Classes\SystemFileAssociations\.jpg\shell\NativeConvert',
    'Registry::HKEY_CURRENT_USER\Software\Classes\SystemFileAssociations\.jpeg\shell\NativeConvert',
    'Registry::HKEY_CURRENT_USER\Software\Classes\SystemFileAssociations\.webp\shell\NativeConvert'
)
foreach ($legacyVerb in $legacyVerbs) {
    if (Test-Path -LiteralPath $legacyVerb) {
        Remove-Item -LiteralPath $legacyVerb -Recurse -Force
    }
}
