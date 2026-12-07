param(
    [Parameter(Mandatory = $true)]
    [string]$BinaryDirectory
)

$ErrorActionPreference = "Stop"
$expected = @("fra-client.exe", "fra-host.exe", "fra-server.exe")

if (-not (Test-Path -LiteralPath $BinaryDirectory -PathType Container)) {
    throw "Binary directory does not exist: $BinaryDirectory"
}

$actual = @(Get-ChildItem -LiteralPath $BinaryDirectory -File -Filter "*.exe" | Select-Object -ExpandProperty Name | Sort-Object)
$wanted = @($expected | Sort-Object)
if (Compare-Object -ReferenceObject $wanted -DifferenceObject $actual) {
    throw "Unexpected binary set. Expected: $($wanted -join ', '). Actual: $($actual -join ', ')"
}

function Get-PeMachine([string]$Path) {
    $stream = [System.IO.File]::OpenRead($Path)
    try {
        $reader = [System.IO.BinaryReader]::new($stream)
        if ($reader.ReadUInt16() -ne 0x5A4D) { throw "Invalid DOS/PE file: $Path" }
        $stream.Position = 0x3C
        $peOffset = $reader.ReadInt32()
        if ($peOffset -lt 64 -or $peOffset -gt ($stream.Length - 6)) { throw "Invalid PE header offset: $Path" }
        $stream.Position = $peOffset
        if ($reader.ReadUInt32() -ne 0x00004550) { throw "Invalid PE signature: $Path" }
        return $reader.ReadUInt16()
    }
    finally {
        $stream.Dispose()
    }
}

foreach ($name in $expected) {
    $path = Join-Path $BinaryDirectory $name
    $item = Get-Item -LiteralPath $path
    if ($item.Length -le 0) { throw "Empty executable: $name" }

    $machine = Get-PeMachine -Path $path
    if ($machine -ne 0x8664) {
        throw "$name is not AMD64/x64 (PE machine 0x$('{0:X4}' -f $machine))"
    }

    $signature = Get-AuthenticodeSignature -FilePath $path
    Write-Host ("{0}: {1:N0} bytes; PE=AMD64; Authenticode={2}" -f $name, $item.Length, $signature.Status)
}

Write-Host "Release binary validation passed."
