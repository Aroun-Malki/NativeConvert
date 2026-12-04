$ErrorActionPreference = 'Stop'
 //aucune idée de ce que je fais, mais ça marche --- IGNORE --- merci IA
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
$compiler = Get-Command 'ISCC.exe' -ErrorAction SilentlyContinue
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

$applicationManifest = Join-Path $repositoryRoot 'Cargo.toml'
$installerScript = Join-Path $PSScriptRoot 'NativeConvert.iss'
$applicationExe = Join-Path $repositoryRoot 'target\release\NativeConvert.exe'
$icon = Join-Path $repositoryRoot 'assets\logo.ico'
$outputDirectory = Join-Path $PSScriptRoot 'dist'

Push-Location $repositoryRoot
try {
    Invoke-CheckedCommand -Executable 'cargo' -Arguments @(
        'build', '--release', '--manifest-path', $applicationManifest
    )
}
finally {
    Pop-Location
}

foreach ($requiredFile in @($applicationExe, $icon, $installerScript)) {
    if (-not (Test-Path -LiteralPath $requiredFile -PathType Leaf)) {
        throw "Required installer input not found: '$requiredFile'."
    }
}

New-Item -ItemType Directory -Path $outputDirectory -Force | Out-Null
Invoke-CheckedCommand -Executable $compilerPath -Arguments @(
    "/O$outputDirectory",
    $installerScript
)

$installer = Join-Path $outputDirectory 'NativeConvert-Setup-x64.exe'
if (-not (Test-Path -LiteralPath $installer -PathType Leaf)) {
    throw "Inno Setup finished without producing '$installer'."
}

Write-Output "Single-file installer created: $installer"
