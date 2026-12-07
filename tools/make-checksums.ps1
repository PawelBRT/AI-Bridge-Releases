<#
.SYNOPSIS
    Writes SHA256SUMS.txt for the files of a release and prints a Markdown table for the
    release notes.

.DESCRIPTION
    Use this on your own computer before you publish a release. Put the release files (for
    example AIBridge-Setup-2.22.1.exe) in one folder and run:

        .\make-checksums.ps1 -Folder C:\path\to\release-files

    For every file in the folder (not in sub-folders) it computes the SHA-256 hash and writes
    SHA256SUMS.txt into the same folder, one line per file: "<hash>  <file name>" (the format
    that sha256sum understands). It then prints a Markdown table (file, size, SHA-256) that
    you can paste into the release description (see RELEASE_TEMPLATE.md).

    Safety: it makes no network calls, deletes nothing and changes no release file. It will
    not overwrite an existing SHA256SUMS.txt unless you pass -Force. An existing
    SHA256SUMS.txt is never hashed itself.

.PARAMETER Folder
    The folder with the release files.

.PARAMETER OutputName
    Name of the checksum file written into the folder. Default: SHA256SUMS.txt

.PARAMETER Force
    Overwrite the checksum file if it already exists.

.EXAMPLE
    .\make-checksums.ps1 -Folder .\release-files
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$Folder,

    [string]$OutputName = 'SHA256SUMS.txt',

    [switch]$Force
)

$ErrorActionPreference = 'Stop'

if (-not (Test-Path -LiteralPath $Folder -PathType Container)) {
    throw "Folder not found: $Folder"
}
if ($OutputName -ne [System.IO.Path]::GetFileName($OutputName)) {
    throw "-OutputName must be a file name without a path: $OutputName"
}

$folderPath = (Resolve-Path -LiteralPath $Folder).Path
$outputPath = Join-Path $folderPath $OutputName

if ((Test-Path -LiteralPath $outputPath) -and -not $Force) {
    throw "$OutputName already exists in $folderPath. Use -Force to overwrite it."
}

$files = @(Get-ChildItem -LiteralPath $folderPath -File |
    Where-Object { $_.Name -ne $OutputName } |
    Sort-Object Name)

if ($files.Count -eq 0) {
    throw "No files to hash in $folderPath"
}

$lines = New-Object System.Collections.Generic.List[string]
$table = New-Object System.Collections.Generic.List[string]
$table.Add('| File | Size | SHA-256 |')
$table.Add('| --- | --- | --- |')

foreach ($file in $files) {
    $hash = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
    $lines.Add("$hash  $($file.Name)")
    if ($file.Length -ge 1MB) {
        $size = '{0:N1} MB' -f ($file.Length / 1MB)
    }
    else {
        $size = '{0:N1} KB' -f ($file.Length / 1KB)
    }
    $table.Add("| ``$($file.Name)`` | $size | ``$hash`` |")
}

# UTF-8 without BOM, LF line endings.
$utf8 = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText($outputPath, (($lines -join "`n") + "`n"), $utf8)

Write-Host "Wrote $outputPath"
Write-Host ''
Write-Host 'Markdown table for the release notes:'
Write-Host ''
$table | ForEach-Object { Write-Host $_ }
