[CmdletBinding()]
param(
    [string]$CertificateThumbprint
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

function Invoke-CheckedCommand {
    param(
        [Parameter(Mandatory = $true)][string]$Executable,
        [Parameter(Mandatory = $true)][string[]]$Arguments
    )

    & $Executable @Arguments
    if ($LASTEXITCODE -ne 0) {
        throw "'$Executable' failed with exit code $LASTEXITCODE."
    }
}

$repositoryRoot = Split-Path -Parent $PSScriptRoot
$manifestPath = Join-Path $PSScriptRoot 'AppxManifest.xml'
$manifest = [xml](Get-Content -LiteralPath $manifestPath -Raw)
$identity = $manifest.SelectSingleNode("/*[local-name()='Package']/*[local-name()='Identity']")
if ($null -eq $identity) {
    throw "The package identity is missing from '$manifestPath'."
}

$publisher = $identity.GetAttribute('Publisher')
$packageVersion = $identity.GetAttribute('Version')
if (-not $CertificateThumbprint) {
    $certificates = @(Get-ChildItem Cert:\CurrentUser\My |
        Where-Object {
            $_.Subject -eq $publisher -and
            $_.HasPrivateKey -and
            $_.NotAfter -gt (Get-Date)
        })
    $trustedThumbprints = @(Get-ChildItem Cert:\CurrentUser\TrustedPeople -ErrorAction SilentlyContinue |
        ForEach-Object { $_.Thumbprint })
    $trustedCertificates = @($certificates |
        Where-Object { $trustedThumbprints -contains $_.Thumbprint })

    if ($trustedCertificates.Count -eq 1) {
        $CertificateThumbprint = $trustedCertificates[0].Thumbprint
    }
    elseif ($certificates.Count -eq 1) {
        $CertificateThumbprint = $certificates[0].Thumbprint
    }
    else {
        throw "Specify -CertificateThumbprint for a valid signing certificate whose subject matches '$publisher'."
    }
}

$CertificateThumbprint = $CertificateThumbprint.Replace(' ', '')
$certificate = Get-Item -LiteralPath "Cert:\CurrentUser\My\$CertificateThumbprint" -ErrorAction SilentlyContinue
if ($null -eq $certificate) {
    throw "Signing certificate '$CertificateThumbprint' was not found in the current user's Personal certificate store."
}
if ($certificate.Subject -ne $publisher) {
    throw "The signing certificate subject '$($certificate.Subject)' must match the package publisher '$publisher'."
}
if (-not $certificate.HasPrivateKey -or $certificate.NotAfter -le (Get-Date)) {
    throw 'The signing certificate must have an accessible private key and must not be expired.'
}

$buildMsixScript = Join-Path $PSScriptRoot 'build-msix.ps1'
$installerScript = Join-Path $PSScriptRoot 'NativeConvert.iss'
$outputDirectory = Join-Path $PSScriptRoot 'dist'

& $buildMsixScript -CertificateThumbprint $CertificateThumbprint

$packageName = '{0}_{1}_{2}.msix' -f `
    $identity.GetAttribute('Name'),
    $packageVersion,
    $identity.GetAttribute('ProcessorArchitecture')
$packageRelativePath = Join-Path 'dist' $packageName
$packagePath = Join-Path $PSScriptRoot $packageRelativePath
$certificatePath = Join-Path $outputDirectory 'NativeConvertDev.cer'
foreach ($requiredFile in @($packagePath, $certificatePath, $installerScript)) {
    if (-not (Test-Path -LiteralPath $requiredFile -PathType Leaf)) {
        throw "Required installer input not found: '$requiredFile'."
    }
}

$compiler = Get-Command 'ISCC.exe' -ErrorAction SilentlyContinue
$compilerPath = $null
if ($null -eq $compiler) {
    foreach ($candidate in @(
        (Join-Path $env:LOCALAPPDATA 'Programs\Inno Setup 6\ISCC.exe'),
        'C:\Program Files (x86)\Inno Setup 6\ISCC.exe',
        'C:\Program Files\Inno Setup 6\ISCC.exe'
    )) {
        if (Test-Path -LiteralPath $candidate -PathType Leaf) {
            $compilerPath = $candidate
            break
        }
    }
}
else {
    $compilerPath = $compiler.Source
}

if (-not $compilerPath) {
    throw 'Inno Setup 6 is required to build the installer. Install it from https://jrsoftware.org/isinfo.php.'
}

New-Item -ItemType Directory -Path $outputDirectory -Force | Out-Null
Invoke-CheckedCommand -Executable $compilerPath -Arguments @(
    "/DAppxPackagePath=$packageRelativePath",
    "/DCertificateThumbprint=$CertificateThumbprint",
    "/DPackageVersion=$packageVersion",
    "/O$outputDirectory",
    $installerScript
)

$installer = Join-Path $outputDirectory 'NativeConvert-Setup-x64.exe'
if (-not (Test-Path -LiteralPath $installer -PathType Leaf)) {
    throw "Inno Setup finished without producing '$installer'."
}

Write-Output "Single-file installer created: $installer"
