#requires -Version 5.1
<#
.SYNOPSIS
  Imports the complete, verified DevelopersiaShop One 0.19.10 transfer package
  into a new Git branch and pushes it to the official GitHub repository.

.EXAMPLE
  .\import-full-root-windows.ps1 -ArchivePath "$HOME\Downloads\DevelopersiaShop-One-0.19.10-Full-Transfer.zip"
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$ArchivePath,

    [string]$RepositoryDirectory = (Join-Path $HOME "DevelopersiaShop-github-import")
)

$ErrorActionPreference = "Stop"
$RepositoryUrl = "https://github.com/has5an-hash/developersiaShop.git"
$BranchName = "work/full-root-import-0.19.10"
$ExpectedArchiveSha256 = "3b01b67409f2a86007db281444bef2d4a78b68ea35e30c64cb4bf068bcc8d87e"

function Invoke-Git {
    param([Parameter(Mandatory = $true)][string[]]$Arguments)
    & git @Arguments
    if ($LASTEXITCODE -ne 0) {
        throw "Git command failed: git $($Arguments -join ' ')"
    }
}

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw "Git for Windows is not installed. Install it, reopen PowerShell, and run this script again."
}

$resolvedArchive = (Resolve-Path -LiteralPath $ArchivePath).Path
$archiveHash = (Get-FileHash -LiteralPath $resolvedArchive -Algorithm SHA256).Hash.ToLowerInvariant()
if ($archiveHash -ne $ExpectedArchiveSha256) {
    throw "Archive SHA-256 mismatch. Expected $ExpectedArchiveSha256 but found $archiveHash. Do not continue with a different archive."
}

if (Test-Path -LiteralPath $RepositoryDirectory) {
    throw "Repository destination already exists: $RepositoryDirectory. Choose a new -RepositoryDirectory or move the existing folder."
}

$tempRoot = Join-Path $env:TEMP ("DevelopersiaShop-0.19.10-" + [guid]::NewGuid().ToString("N"))
$extractRoot = Join-Path $tempRoot "extract"
New-Item -ItemType Directory -Path $extractRoot -Force | Out-Null

Write-Host "1/6 Verifying and extracting the archive..."
Expand-Archive -LiteralPath $resolvedArchive -DestinationPath $extractRoot
$payload = Join-Path $extractRoot "DevelopersiaShop-One-0.19.10-Full-Transfer"
if (-not (Test-Path -LiteralPath $payload -PathType Container)) {
    throw "Expected transfer folder was not found inside the archive."
}

Write-Host "2/6 Checking sensitive files and GitHub file-size limits..."
$files = @(Get-ChildItem -LiteralPath $payload -File -Recurse -Force)
$blocked = @($files | Where-Object {
    $_.Name -eq "wp-config.php" -or
    $_.Name -eq ".env" -or
    $_.Name -in @("id_rsa", "id_ed25519", "auth.json", "credentials.json") -or
    $_.Extension -in @(".pem", ".p12", ".pfx", ".key")
})
if ($blocked.Count -gt 0) {
    $blocked | ForEach-Object { Write-Host ("BLOCKED: " + $_.FullName) }
    throw "Potential secret/configuration files were found. Nothing was pushed."
}
$oversized = @($files | Where-Object { $_.Length -ge 100MB })
if ($oversized.Count -gt 0) {
    $oversized | ForEach-Object { Write-Host ("OVER 100MB: " + $_.FullName + " (" + $_.Length + " bytes)") }
    throw "GitHub's normal per-file limit would be exceeded. Nothing was pushed."
}

Write-Host "3/6 Verifying all SHA-256 entries..."
$manifest = Join-Path $payload "SHA256SUMS.txt"
if (-not (Test-Path -LiteralPath $manifest -PathType Leaf)) {
    throw "SHA256SUMS.txt is missing."
}
$verified = 0
foreach ($line in Get-Content -LiteralPath $manifest) {
    if ([string]::IsNullOrWhiteSpace($line)) { continue }
    $parts = $line -split '\s{2}', 2
    if ($parts.Count -ne 2) { throw "Invalid checksum manifest line: $line" }
    $expected = $parts[0].Trim().ToLowerInvariant()
    $relative = $parts[1].Trim()
    if ($relative.StartsWith("./")) { $relative = $relative.Substring(2) }
    $relative = $relative -replace '/', [IO.Path]::DirectorySeparatorChar
    $filePath = Join-Path $payload $relative
    if (-not (Test-Path -LiteralPath $filePath -PathType Leaf)) {
        throw "Manifest file is missing: $relative"
    }
    $actual = (Get-FileHash -LiteralPath $filePath -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($actual -ne $expected) {
        throw "Checksum mismatch: $relative"
    }
    $verified++
}
Write-Host ("Verified " + $verified + " files.")

Write-Host "4/6 Cloning the repository and creating the import branch..."
Invoke-Git -Arguments @("clone", "--branch", "main", "--single-branch", $RepositoryUrl, $RepositoryDirectory)
Invoke-Git -Arguments @("-C", $RepositoryDirectory, "switch", "-c", $BranchName)

Write-Host "5/6 Copying the extracted root file-by-file..."
& robocopy $payload $RepositoryDirectory /E /COPY:DAT /DCOPY:DAT /R:2 /W:2 /XD .git
$robocopyCode = $LASTEXITCODE
if ($robocopyCode -ge 8) {
    throw "Robocopy failed with exit code $robocopyCode. No commit was created."
}

Invoke-Git -Arguments @("-C", $RepositoryDirectory, "add", "--all")
$staged = & git -C $RepositoryDirectory diff --cached --name-only
if ($LASTEXITCODE -ne 0) { throw "Could not inspect staged files." }
if (-not $staged) {
    Write-Host "No changes were found; the repository already contains this package."
    return
}

Write-Host ("Staged paths: " + @($staged).Count)
& git -C $RepositoryDirectory diff --cached --check
if ($LASTEXITCODE -ne 0) {
    throw "Git whitespace checks found issues. Review the staged changes before committing."
}

Write-Host "6/6 Creating the commit and pushing the branch..."
Invoke-Git -Arguments @("-C", $RepositoryDirectory, "commit", "-m", "chore: import full DevelopersiaShop One 0.19.10 runtime")
Invoke-Git -Arguments @("-C", $RepositoryDirectory, "push", "-u", "origin", $BranchName)

$head = (& git -C $RepositoryDirectory rev-parse HEAD).Trim()
Write-Host ""
Write-Host "SUCCESS: Full root pushed to GitHub."
Write-Host ("Branch: " + $BranchName)
Write-Host ("Commit: " + $head)
Write-Host ("Create/review PR: https://github.com/has5an-hash/developersiaShop/compare/main..." + $BranchName)
Write-Host ("Local repository: " + $RepositoryDirectory)
