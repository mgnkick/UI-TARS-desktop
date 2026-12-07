param(
    [Parameter(Mandatory = $true)]
    [string]$BinaryDirectory,
    [Parameter(Mandatory = $true)]
    [string]$OutputDirectory,
    [Parameter(Mandatory = $true)]
    [string]$CommitSha
)

$ErrorActionPreference = "Stop"
New-Item -ItemType Directory -Force -Path $OutputDirectory | Out-Null
$packageDir = Join-Path $OutputDirectory "package"
New-Item -ItemType Directory -Force -Path $packageDir | Out-Null

$names = @("fra-client.exe", "fra-host.exe", "fra-server.exe")
foreach ($name in $names) {
    $source = Join-Path $BinaryDirectory $name
    if (-not (Test-Path -LiteralPath $source -PathType Leaf)) {
        throw "Missing validated executable: $name"
    }
    Copy-Item -LiteralPath $source -Destination $packageDir -Force
}

$zipPath = Join-Path $OutputDirectory "FRA-bootstrap-windows-x64.zip"
if (Test-Path -LiteralPath $zipPath) { Remove-Item -LiteralPath $zipPath -Force }
Compress-Archive -Path (Join-Path $packageDir "*") -DestinationPath $zipPath -CompressionLevel Optimal

$files = @()
foreach ($file in (Get-ChildItem -LiteralPath $packageDir -File | Sort-Object Name)) {
    $hash = Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256
    $files += [pscustomobject]@{ file = $file.Name; sha256 = $hash.Hash; bytes = $file.Length }
}
$zipHash = Get-FileHash -LiteralPath $zipPath -Algorithm SHA256
$files += [pscustomobject]@{ file = [IO.Path]::GetFileName($zipPath); sha256 = $zipHash.Hash; bytes = (Get-Item $zipPath).Length }

$manifest = [ordered]@{
    product = "Freedom Remote Assistant"
    version = "0.1.0-bootstrap"
    architecture = "windows-x64"
    commit = $CommitSha
    generated_utc = [DateTime]::UtcNow.ToString("o")
    files = $files
}
$manifestPath = Join-Path $OutputDirectory "manifest.json"
$manifest | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath $manifestPath -Encoding utf8

$lines = foreach ($entry in $files) { "$($entry.sha256)  $($entry.file)" }
$lines | Set-Content -LiteralPath (Join-Path $OutputDirectory "SHA256SUMS.txt") -Encoding ascii
Write-Host "Created archive and SHA-256 manifest."
