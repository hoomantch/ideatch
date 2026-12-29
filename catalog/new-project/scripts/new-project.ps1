<#
.SYNOPSIS
  Create a new project folder from the new-project skill templates.

.DESCRIPTION
  Downloads the templates (AGENTS.md, PROJECT.md, ROADMAP.md, DECISIONS.md, SESSION.md,
  gitignore.template) from the GitHub URL in source.txt (or a local folder), copies them
  into a new project folder, replaces the <Project Name> placeholder, and (optionally)
  initializes git with an initial commit.

  Template source order:
    1. -Source (http/https URL or local folder, either the skill folder or its templates folder)
    2. source.txt in the skill folder (raw GitHub URL)
    3. local cache (cache\templates) when the download fails
    4. templates\ in the skill folder (offline fallback)

.PARAMETER Name
  Project name / new project folder name. Required.

.PARAMETER Location
  Parent folder where the project will be created. Default: current directory.

.PARAMETER NoGit
  Skip git initialization and the initial commit.

.PARAMETER Force
  Allow copying templates into an existing folder (templates are overwritten; .gitignore is not).

.PARAMETER Source
  Override the template source: URL (http/https) or local folder (skill folder or templates folder).

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\new-project.ps1 -Name ShopApp -Location "D:\Projects"

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\new-project.ps1 -Name DailyNotes -NoGit
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$Name,

    [string]$Location = ".",

    [switch]$NoGit,

    [switch]$Force,

    [string]$Source = ""
)

$ErrorActionPreference = "Stop"

# --- Validate project name -------------------------------------------------
if ([string]::IsNullOrWhiteSpace($Name)) {
    throw "Project name must not be empty."
}
$Name = $Name.Trim()
$invalidChars = [System.IO.Path]::GetInvalidFileNameChars()
if ($Name.IndexOfAny($invalidChars) -ge 0) {
    throw "Project name contains invalid characters: $Name"
}
if ($Name.EndsWith(".") -or $Name.EndsWith(" ")) {
    throw "Project name must not end with a dot or space: $Name"
}
if ($Name -match "[\\/]") {
    throw "Project name must be a single folder name, not a path: $Name"
}
$reserved = @("CON", "PRN", "AUX", "NUL", "COM1", "COM2", "COM3", "COM4", "COM5", "COM6", "COM7", "COM8", "COM9", "LPT1", "LPT2", "LPT3", "LPT4", "LPT5", "LPT6", "LPT7", "LPT8", "LPT9")
$baseName = ($Name -split '\.')[0]
if ($reserved -contains $baseName.ToUpperInvariant()) {
    throw "Project name is a reserved Windows device name: $Name"
}

# --- Skill folder & template list ------------------------------------------
$skillDir = Split-Path -Parent $PSScriptRoot
$localTemplateDir = Join-Path $skillDir "templates"
$cacheDir = Join-Path $skillDir "cache\templates"
$sourceFile = Join-Path $skillDir "source.txt"

$files = @("AGENTS.md", "PROJECT.md", "ROADMAP.md", "DECISIONS.md", "SESSION.md", "gitignore.template")

function Read-TemplatesFromDir {
    param([string]$Dir)
    $result = @{}
    foreach ($f in $files) {
        $p = Join-Path $Dir $f
        if (-not (Test-Path -LiteralPath $p)) {
            throw "Template not found: $p"
        }
        $result[$f] = [string](Get-Content -LiteralPath $p -Raw -Encoding UTF8)
    }
    return $result
}

function Get-SourceSetting {
    if (-not [string]::IsNullOrWhiteSpace($Source)) {
        return $Source.Trim()
    }
    if (Test-Path -LiteralPath $sourceFile) {
        $lines = Get-Content -LiteralPath $sourceFile -Encoding UTF8
        foreach ($line in $lines) {
            $t = ([string]$line).Trim()
            if ($t.Length -eq 0) { continue }
            if ($t.StartsWith("#")) { continue }
            return $t
        }
    }
    return ""
}

# --- Fetch templates (GitHub -> cache -> local) ----------------------------
$source = Get-SourceSetting
$templates = $null
$sourceLabel = ""

if ($source -match '^https?://') {
    $base = $source.TrimEnd('/')
    $templateBase = "$base/templates"
    if ($base -match '/templates$') {
        $templateBase = $base
        $base = $base -replace '/templates$', ''
    }
    $remote = @{}
    $ok = $false
    try {
        try {
            [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
        } catch { }
        $wc = New-Object System.Net.WebClient
        $wc.Encoding = [System.Text.Encoding]::UTF8
        try {
            foreach ($f in $files) {
                $url = "$templateBase/$f"
                $text = [string]($wc.DownloadString($url))
                if ([string]::IsNullOrWhiteSpace($text)) {
                    throw "Empty file: $url"
                }
                $remote[$f] = $text
            }
        } finally {
            $wc.Dispose()
        }
        $ok = $true
    } catch {
        Write-Host "WARNING: failed to download templates from $base ($($_.Exception.Message))." -ForegroundColor Yellow
    }

    if ($ok) {
        $templates = $remote
        $sourceLabel = "GitHub/HTTP: $base"
        try {
            if (-not (Test-Path -LiteralPath $cacheDir)) {
                New-Item -ItemType Directory -Path $cacheDir -Force | Out-Null
            }
            $utf8Cache = New-Object System.Text.UTF8Encoding($false)
            foreach ($f in $files) {
                [System.IO.File]::WriteAllText((Join-Path $cacheDir $f), [string]$remote[$f], $utf8Cache)
            }
        } catch {
            Write-Host "WARNING: failed to save cache: $($_.Exception.Message)" -ForegroundColor Yellow
        }
    } elseif (Test-Path -LiteralPath $cacheDir) {
        try {
            $templates = Read-TemplatesFromDir -Dir $cacheDir
            $sourceLabel = "local cache: $cacheDir"
            Write-Host "Using the last cached templates." -ForegroundColor Yellow
        } catch {
            Write-Host "WARNING: cache is not valid: $($_.Exception.Message)" -ForegroundColor Yellow
            $templates = $null
        }
    }
} elseif (-not [string]::IsNullOrWhiteSpace($source)) {
    $dir = $source.TrimEnd([char[]]@('\', '/'))
    if ((Split-Path -Leaf $dir) -ne "templates") {
        $sub = Join-Path $dir "templates"
        if (Test-Path -LiteralPath $sub) { $dir = $sub }
    }
    $templates = Read-TemplatesFromDir -Dir $dir
    $sourceLabel = "local folder: $dir"
}

if ($null -eq $templates) {
    $templates = Read-TemplatesFromDir -Dir $localTemplateDir
    $sourceLabel = "local templates (fallback): $localTemplateDir"
}

# --- Prepare the target folder ---------------------------------------------
if (-not (Test-Path -LiteralPath $Location)) {
    New-Item -ItemType Directory -Path $Location -Force | Out-Null
}
$locationFull = (Resolve-Path -LiteralPath $Location).Path
$projectDir = Join-Path $locationFull $Name

$createdProjectFolder = $false
if (Test-Path -LiteralPath $projectDir) {
    $isFolder = (Get-Item -LiteralPath $projectDir).PSIsContainer
    if (-not $isFolder) {
        throw "A FILE with that name already exists (not a folder): $projectDir"
    }
    $existing = @(Get-ChildItem -LiteralPath $projectDir -Force)
    if (($existing.Count -gt 0) -and (-not $Force)) {
        throw "Folder already exists and is not empty: $projectDir`nUse -Force to copy the templates again (files with the same name are overwritten)."
    }
    Write-Host "Folder already exists: $projectDir (templates will be overwritten)" -ForegroundColor Yellow
} else {
    New-Item -ItemType Directory -Path $projectDir | Out-Null
    $createdProjectFolder = $true
}

# --- Copy templates (UTF-8 without BOM, replace the name placeholder) ------
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
Write-Host "Template source     : $sourceLabel"
Write-Host "Copying templates to: $projectDir"
foreach ($f in $files) {
    if ($f -eq "gitignore.template") { continue }
    $dst = Join-Path $projectDir $f
    $content = ([string]$templates[$f]).Replace("<Project Name>", $Name)
    [System.IO.File]::WriteAllText($dst, $content, $utf8NoBom)
    Write-Host "  + $f"
}

$gitignoreDst = Join-Path $projectDir ".gitignore"
if (-not (Test-Path -LiteralPath $gitignoreDst)) {
    [System.IO.File]::WriteAllText($gitignoreDst, [string]$templates["gitignore.template"], $utf8NoBom)
    Write-Host "  + .gitignore"
} else {
    Write-Host "  = .gitignore (already exists, not overwritten)"
}

# --- Initialize git (optional) ---------------------------------------------
if (-not $NoGit) {
    if (-not $createdProjectFolder) {
        Write-Host "Existing folder: automatic Git initialization/commit skipped to protect its history and staged changes." -ForegroundColor Yellow
    } else {
    $gitCmd = Get-Command git -ErrorAction SilentlyContinue
    if (-not $gitCmd) {
        Write-Host ""
        Write-Host "WARNING: git was not found in PATH. Git initialization skipped." -ForegroundColor Yellow
        Write-Host "Once git is installed, run inside the project folder:"
        Write-Host "  git init ; git add -A ; git commit -m `"chore: project foundation`""
    } else {
        if (-not (Test-Path -LiteralPath (Join-Path $projectDir ".git"))) {
            & git -C $projectDir init | Out-Null
        }
        & git -C $projectDir add -- AGENTS.md PROJECT.md ROADMAP.md DECISIONS.md SESSION.md .gitignore
        if ($LASTEXITCODE -ne 0) { throw "Git staging failed (exit code $LASTEXITCODE)." }

        $userName = (& git config user.name) 2>$null
        $userEmail = (& git config user.email) 2>$null

        if ([string]::IsNullOrWhiteSpace($userName) -or [string]::IsNullOrWhiteSpace($userEmail)) {
            Write-Host ""
            Write-Host "WARNING: git identity (user.name / user.email) is not set. Initial commit skipped." -ForegroundColor Yellow
            Write-Host "Set it once:  git config --global user.name `"Your Name`" ; git config --global user.email `"you@example.com`""
            Write-Host "Then in the project folder:  git commit -m `"chore: project foundation`""
        } else {
            & git -C $projectDir commit -m "chore: project foundation (workflow templates)" | Out-Null
            if ($LASTEXITCODE -ne 0) {
                Write-Host "WARNING: initial commit failed. Check the git output above." -ForegroundColor Yellow
            } else {
                Write-Host "Git repo created + initial commit succeeded." -ForegroundColor Green
            }
        }
    }
    }
}

# --- Summary ----------------------------------------------------------------
Write-Host ""
Write-Host "DONE. Project created at: $projectDir" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:"
Write-Host "  1. Open the project folder in your editor / coding agent."
Write-Host "  2. Fill in PROJECT.md (Phase 1) and approve it with the user."
Write-Host "  3. Build ROADMAP.md (small tasks + verification commands)."
Write-Host "  4. Ask the AI to read: AGENTS.md, PROJECT.md, ROADMAP.md, DECISIONS.md, SESSION.md"
