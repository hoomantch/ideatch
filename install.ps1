<#
.SYNOPSIS
  Install the new-project skill into OpenCode.

.DESCRIPTION
  Installs the files listed in catalog/index.json. A destination manifest tracks files
  managed by this installer so obsolete, unchanged package files can be removed safely
  during later updates. Unknown user files and locally modified obsolete files are kept.
  When -RepoUrl is provided, the template source URL is also written to the catalog source.

.PARAMETER RepoUrl
  Raw URL of the skill folder on GitHub.

.PARAMETER Destination
  Installation folder for the skill. Default: ~/.config/opencode/skills/new-project.
#>
[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [string]$RepoUrl = "",
    [string]$Destination = ""
)

$ErrorActionPreference = "Stop"
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$root = $PSScriptRoot
$sourceSkill = Join-Path (Join-Path $root "catalog") "new-project"
$indexPath = Join-Path (Join-Path $root "catalog") "index.json"
$manifestName = ".new-project-kit-manifest.json"

if (-not (Test-Path -LiteralPath (Join-Path $sourceSkill "SKILL.md"))) {
    throw "Skill folder not found: $sourceSkill"
}
if (-not (Test-Path -LiteralPath $indexPath)) {
    throw "Skill catalog not found: $indexPath"
}

$index = Get-Content -LiteralPath $indexPath -Raw -Encoding UTF8 | ConvertFrom-Json
$skillEntry = @($index.skills | Where-Object { $_.name -eq "new-project" }) | Select-Object -First 1
if ($null -eq $skillEntry -or $null -eq $skillEntry.files -or $skillEntry.files.Count -eq 0) {
    throw "The catalog does not contain a valid new-project package file list."
}
$packageVersion = [string]$skillEntry.version
$packageFiles = @()
foreach ($relativePath in $skillEntry.files) {
    $relative = ([string]$relativePath) -replace "\\", "/"
    if ([string]::IsNullOrWhiteSpace($relative) -or $relative.StartsWith("/") -or $relative -match '(^|/)\.\.(/|$)' -or $relative -match '^[A-Za-z]:') {
        throw "Unsafe package path in catalog: $relativePath"
    }
    $sourcePath = Join-Path $sourceSkill ($relative -replace "/", [System.IO.Path]::DirectorySeparatorChar)
    if (-not (Test-Path -LiteralPath $sourcePath -PathType Leaf)) {
        throw "Catalog package file is missing: $sourcePath"
    }
    $packageFiles += $relative
}

if ([string]::IsNullOrWhiteSpace($Destination)) {
    $Destination = Join-Path (Join-Path (Join-Path (Join-Path $HOME ".config") "opencode") "skills") "new-project"
}

if (-not [string]::IsNullOrWhiteSpace($RepoUrl)) {
    $url = $RepoUrl.Trim().TrimEnd('/')
    $parsedRepoUri = $null
    $isValidRepoUri = [System.Uri]::TryCreate($url, [System.UriKind]::Absolute, [ref]$parsedRepoUri)
    if (-not $isValidRepoUri -or @("http", "https") -notcontains $parsedRepoUri.Scheme -or [string]::IsNullOrWhiteSpace($parsedRepoUri.Host)) {
        throw "RepoUrl must be a valid absolute HTTP or HTTPS URL with a host."
    }
    $sourceContent = @(
        "# Template source for the new-project skill.",
        "# Raw GitHub URL of the skill folder, written automatically by install.ps1.",
        $url
    ) -join "`n"
    $sourceContent = $sourceContent + "`n"
    $sourceFile = Join-Path $sourceSkill "source.txt"
    if ($PSCmdlet.ShouldProcess($sourceFile, "Update template source URL")) {
        [System.IO.File]::WriteAllText($sourceFile, $sourceContent, $utf8NoBom)
        Write-Host "source.txt in catalog/new-project updated (remember to commit + push to GitHub)." -ForegroundColor Yellow
    }
}

$installPerformed = $false
if ($PSCmdlet.ShouldProcess($Destination, "Install or update the new-project skill")) {
    if (-not (Test-Path -LiteralPath $Destination)) {
        New-Item -ItemType Directory -Path $Destination -Force | Out-Null
    }
    if (-not (Test-Path -LiteralPath $Destination -PathType Container)) {
        throw "Installation destination is not a directory: $Destination"
    }

    $manifestPath = Join-Path $Destination $manifestName
    $previousManaged = @{}
    if (Test-Path -LiteralPath $manifestPath -PathType Leaf) {
        try {
            $previous = Get-Content -LiteralPath $manifestPath -Raw -Encoding UTF8 | ConvertFrom-Json
            foreach ($entry in $previous.files) {
                if ($null -ne $entry.path -and $null -ne $entry.sha256) {
                    $oldRelative = ([string]$entry.path) -replace "\\", "/"
                    if ([string]::IsNullOrWhiteSpace($oldRelative) -or $oldRelative.StartsWith("/") -or $oldRelative -match '(^|/)\.\.(/|$)' -or $oldRelative -match '^[A-Za-z]:') {
                        throw "Unsafe path in installer manifest: $($entry.path)"
                    }
                    $previousManaged[$oldRelative] = [string]$entry.sha256
                }
            }
        } catch {
            throw "The installer manifest is invalid; refusing to remove or overwrite managed files: $($_.Exception.Message)"
        }
    } else {
        Write-Host "No prior installer manifest found; untracked legacy files will be preserved." -ForegroundColor Yellow
    }

    $currentSet = @{}
    foreach ($relative in $packageFiles) { $currentSet[$relative] = $true }

    foreach ($oldPath in @($previousManaged.Keys)) {
        if ($currentSet.ContainsKey($oldPath)) { continue }
        $oldDestination = Join-Path $Destination ($oldPath -replace "/", [System.IO.Path]::DirectorySeparatorChar)
        if (-not (Test-Path -LiteralPath $oldDestination -PathType Leaf)) { continue }
        $oldHash = (Get-FileHash -LiteralPath $oldDestination -Algorithm SHA256).Hash
        if ($oldHash -eq $previousManaged[$oldPath]) {
            Remove-Item -LiteralPath $oldDestination -Force
            Write-Host "  - removed obsolete managed file: $oldPath"
        } else {
            Write-Host "  ! kept locally modified obsolete file: $oldPath" -ForegroundColor Yellow
        }
    }

    function Backup-InstallerFile {
        param([string]$SourcePath, [string]$RelativePath, [string]$DestinationRoot)
        $backupRoot = Join-Path $DestinationRoot (".ideatch-backups/" + (Get-Date -Format "yyyyMMdd-HHmmss-fff"))
        $backupPath = Join-Path $backupRoot ($RelativePath -replace "/", [System.IO.Path]::DirectorySeparatorChar)
        $backupParent = Split-Path -Parent $backupPath
        if (-not (Test-Path -LiteralPath $backupParent)) { New-Item -ItemType Directory -Path $backupParent -Force | Out-Null }
        Copy-Item -LiteralPath $SourcePath -Destination $backupPath -Force
        Write-Host "  ! backed up locally modified or untracked file: $RelativePath -> $backupPath" -ForegroundColor Yellow
    }

    $manifestEntries = @()
    foreach ($relative in $packageFiles) {
        $sourcePath = Join-Path $sourceSkill ($relative -replace "/", [System.IO.Path]::DirectorySeparatorChar)
        $destinationPath = Join-Path $Destination ($relative -replace "/", [System.IO.Path]::DirectorySeparatorChar)
        $parent = Split-Path -Parent $destinationPath
        if (-not (Test-Path -LiteralPath $parent)) {
            New-Item -ItemType Directory -Path $parent -Force | Out-Null
        }
        if ((Test-Path -LiteralPath $destinationPath) -and -not (Test-Path -LiteralPath $destinationPath -PathType Leaf)) {
            throw "A directory conflicts with a package file path: $destinationPath"
        }
        if (Test-Path -LiteralPath $destinationPath -PathType Leaf) {
            $destinationHash = (Get-FileHash -LiteralPath $destinationPath -Algorithm SHA256).Hash
            $knownHash = $null
            if ($previousManaged.ContainsKey($relative)) { $knownHash = [string]$previousManaged[$relative] }
            if (($null -eq $knownHash) -or ($destinationHash -ne $knownHash)) {
                Backup-InstallerFile -SourcePath $destinationPath -RelativePath $relative -DestinationRoot $Destination
            }
        }
        Copy-Item -LiteralPath $sourcePath -Destination $destinationPath -Force
        $hash = (Get-FileHash -LiteralPath $destinationPath -Algorithm SHA256).Hash
        $manifestEntries += [pscustomobject]@{ path = $relative; sha256 = $hash }
    }

    $manifest = [pscustomobject]@{
        package = "new-project"
        version = $packageVersion
        files = $manifestEntries
    }
    $manifestJson = $manifest | ConvertTo-Json -Depth 6
    [System.IO.File]::WriteAllText($manifestPath, $manifestJson + "`n", $utf8NoBom)
    $installPerformed = $true
}

$configuredUrl = ""
$destSource = Join-Path $Destination "source.txt"
if (Test-Path -LiteralPath $destSource) {
    foreach ($line in (Get-Content -LiteralPath $destSource -Encoding UTF8)) {
        $t = ([string]$line).Trim()
        if ($t.Length -eq 0) { continue }
        if ($t.StartsWith("#")) { continue }
        $configuredUrl = $t
        break
    }
}

Write-Host ""
if ($installPerformed) {
    Write-Host "Skill installed at: $Destination (package version $packageVersion)" -ForegroundColor Green
} else {
    Write-Host "Installation previewed; no skill files were changed." -ForegroundColor Yellow
}
if ([string]::IsNullOrWhiteSpace($configuredUrl)) {
    Write-Host "GitHub template source: NOT SET YET (using local/cached templates for now)." -ForegroundColor Yellow
} else {
    Write-Host "GitHub template source: $configuredUrl"
}
Write-Host ""
Write-Host "How to use in OpenCode:"
Write-Host "  - Type a request like: create a new project named MyApp in D:\Projects"
Write-Host "  - or invoke the skill: @new-project"
Write-Host ""
Write-Host "Run the script directly:"
$scriptHost = "pwsh"
if ($PSVersionTable.PSEdition -eq "Desktop") { $scriptHost = "powershell" }
$generatorPath = Join-Path (Join-Path $Destination "scripts") "new-project.ps1"
Write-Host "  $scriptHost -NoProfile -File `"$generatorPath`" -Name MyApp -Location `"$HOME/Projects`""
