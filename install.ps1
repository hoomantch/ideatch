<#
.SYNOPSIS
  Install the new-project skill into OpenCode (global: ~/.config/opencode/skills/new-project).

.DESCRIPTION
  Copies the catalog\new-project folder into the OpenCode skills folder. When -RepoUrl is
  provided, the GitHub template source URL is also written to catalog\new-project\source.txt
  (for committing) and to the installed copy of the skill.

.PARAMETER RepoUrl
  Raw URL of the skill folder on GitHub, for example:
  https://raw.githubusercontent.com/<USER>/<REPO>/main/catalog/new-project

.PARAMETER Destination
  Installation folder for the skill. Default: ~/.config/opencode/skills/new-project

.EXAMPLE
  .\install.ps1

.EXAMPLE
  .\install.ps1 -RepoUrl "https://raw.githubusercontent.com/hoomantch/new-project-kit/main/catalog/new-project"
#>
[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [string]$RepoUrl = "",
    [string]$Destination = ""
)

$ErrorActionPreference = "Stop"
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

$root = $PSScriptRoot
$sourceSkill = Join-Path $root "catalog\new-project"
if (-not (Test-Path -LiteralPath (Join-Path $sourceSkill "SKILL.md"))) {
    throw "Skill folder not found: $sourceSkill"
}

if ([string]::IsNullOrWhiteSpace($Destination)) {
    $Destination = Join-Path $HOME ".config\opencode\skills\new-project"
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
        Write-Host "source.txt in catalog\new-project updated (remember to commit + push to GitHub)." -ForegroundColor Yellow
    }
}

$installPerformed = $false
if ($PSCmdlet.ShouldProcess($Destination, "Install or update the new-project skill")) {
    if (-not (Test-Path -LiteralPath $Destination)) {
        New-Item -ItemType Directory -Path $Destination -Force | Out-Null
    }
    Copy-Item -Path (Join-Path $sourceSkill "*") -Destination $Destination -Recurse -Force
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
    Write-Host "Skill installed at: $Destination" -ForegroundColor Green
} else {
    Write-Host "Installation previewed; no skill files were changed." -ForegroundColor Yellow
}
if ([string]::IsNullOrWhiteSpace($configuredUrl)) {
    Write-Host "GitHub template source: NOT SET YET (using local/cached templates for now)." -ForegroundColor Yellow
    Write-Host "After the GitHub repo exists, run:"
    Write-Host "  .\install.ps1 -RepoUrl `"https://raw.githubusercontent.com/<USER>/<REPO>/main/catalog/new-project`""
} else {
    Write-Host "GitHub template source: $configuredUrl"
}
Write-Host ""
Write-Host "How to use in OpenCode:"
Write-Host "  - Type a request like: create a new project named MyApp in D:\Projects"
Write-Host "  - or invoke the skill: @new-project"
Write-Host ""
Write-Host "Run the script directly:"
Write-Host "  powershell -ExecutionPolicy Bypass -File `"$Destination\scripts\new-project.ps1`" -Name MyApp -Location `"D:\Projects`""
